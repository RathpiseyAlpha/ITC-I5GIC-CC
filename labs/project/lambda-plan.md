# Capstone: Lambda Plan

A team report in two parts:

- **Part A: read first.** What an event-driven function is, a worked example of a real app, and how to find and define the events in your own app. Do not copy it.
- **Part B: the report.** Copy everything under the Part B heading to `docs/lambda/lambda-plan.md` in your **team repository**. Put its pictures in `docs/lambda/images/` and any function code in `lambda/<function-name>/lambda_function.py`. Push through a pull request that another member reviews and merges. Then the team leader opens **Team → Milestones → Lambda plan** on the course website and presses **Send**: the send records the repository's latest commit, so merge everything before the leader sends.

The goal is to find the events in **your own app** that a Lambda function should handle, and to design the first one in enough detail to build it.

---

# Part A: Read first

## A1. What an event-driven function is

In Lab 6 you uploaded a file to an S3 bucket, and a few seconds later it had moved into a folder named after its type. Nobody pressed a button and no server was running: the upload itself started the code. That is the **event-driven** model:

1. **Something happens** in an AWS service: a file is uploaded to S3, a file is deleted, a request arrives, a time of day comes.
2. **AWS sends an event**: a short JSON message that describes what happened (which bucket, which file, what size).
3. **Lambda runs your function** with that event. The function does **one job** with it.
4. **The function writes a result** somewhere (a table, another folder, a log line) and stops.

![How an event-driven Lambda function works](figures/lambda-how-it-works.svg)

| Word | Meaning | In Lab 6 |
|---|---|---|
| Event source | The service where something happens | The S3 bucket `my-bucket-<Account ID>` |
| Event | The JSON message that describes what happened | `ObjectCreated:Put` with the bucket name and the object key |
| Trigger | The link that says "when this event happens here, run that function", with optional filters | S3 trigger, event type PUT |
| Function | Your code, packaged with its settings (runtime, memory, timeout, role) | `educative-lambda-function`, Python 3.12 |
| Handler | The function in your code that Lambda calls with the event | `lambda_handler(event, context)` |
| Execution role | What the function is allowed to do in AWS | `LabRole` |
| Logs | Every `print()` goes to CloudWatch Logs, one log group per function | `/aws/lambda/educative-lambda-function` |

Why use it: there is no server to start, patch or pay for while idle; you pay per run; and when 50 files arrive at once, Lambda runs many copies of the function side by side. The limits: one run lasts **at most 15 minutes** (the default timeout is only **3 seconds**, so raise it when your job needs more), and the function keeps nothing in memory between runs, so anything it must remember goes into S3 or a database.

### What the event looks like in code

The S3 event your function receives holds a list of records. These are the fields you will use most:

```python
import urllib.parse

def lambda_handler(event, context):
    for record in event['Records']:                      # usually one record per event
        name = record['eventName']                        # 'ObjectCreated:Put', 'ObjectRemoved:Delete', ...
        bucket = record['s3']['bucket']['name']           # 'team3-uploads-123456789012'
        key = urllib.parse.unquote_plus(record['s3']['object']['key'])   # 'incoming/my cat.jpg'
        size = record['s3']['object'].get('size', 0)     # bytes; absent on delete events
        print(f'{name} {bucket}/{key} {size} bytes')
```

The object key arrives URL-encoded (a space becomes `+`), so decode it with `unquote_plus` before you use it.

### What fits Lambda, and what does not

| Good fit | Poor fit |
|---|---|
| Work that follows an event: check, sort, record, count or clean up after an upload | The page a user is waiting for: the web app on EC2 answers it (an API with Lambda comes in Lab 7) |
| Short jobs: seconds, at most minutes | Jobs longer than 15 minutes, such as converting a two-hour video |
| Work that comes in bursts (many uploads at once, then nothing) | A program that must run all the time, such as a game server or a chat server |
| One small job per function | A job that needs a large program or library your function cannot include easily |

## A2. A worked example: ShopLink

ShopLink is a small online marketplace: sellers list items with a photo, and buyers browse and order. Its team went through its user stories and wrote one "When ___, then ___" sentence for each thing that should happen automatically. The picture shows the result. Three rows start from S3 events, so the team can build them now. Two need things not covered yet, so they are marked **Later**. The bottom box shows one thing they decided is **not** a Lambda job at all.

![Worked example: the events and functions of ShopLink](figures/lambda-example-app.svg)

ShopLink's names start with `shop-`; yours start with `team<N>-` (see the naming rules below). Notice three design choices:

- **The functions chain through folders.** `shop-check-photo` moves a good photo from `incoming/` into `photos/`. That copy is itself an S3 event, which starts `shop-record-photo`. Each function stays small and does one job, and each can be tested alone.
- **Input and output are in different folders**, so no function is started by its own output (the loop problem from Lab 6).
- **Each name is a verb and a thing**, so the console list reads like a description of the app: check photo, record photo, clean photo.

### The first function ShopLink built

| Item | ShopLink's answer |
|---|---|
| Function name | `shop-check-photo` |
| User story it serves | "As a seller, I want to add a photo to my listing so that buyers can see the item." |
| Trigger | Bucket `shop-uploads-<Account ID>` · Event type `PUT` · Prefix `incoming/` · No suffix filter (the function checks the type itself) |
| What it reads from the event | Bucket name and object key |
| What it does | 1. Skip the file if it is already gone (the event came twice). 2. Accept `.jpg`, `.jpeg` or `.png` up to 5 MB. 3. Copy the file to `photos/` if accepted, otherwise to `rejected/`. 4. Delete it from `incoming/`. 5. Log one line. |
| What it writes, and where | The file in `photos/` or `rejected/`, and one log line |
| Runtime, role | Python 3.12, `LabRole` |
| Memory and timeout | 128 MB, 10 seconds (a copy and a delete take well under a second) |
| Log line that proves it ran | `accepted incoming/cat.jpg (52310 bytes) -> photos/cat.jpg` |
| What happens if it fails | Lambda retries a failed S3-triggered run; the file stays in `incoming/` until a run succeeds |
| Loop check | It writes into the same bucket, but only under `photos/` and `rejected/`, and its trigger watches only `incoming/`. No loop. |

```python
import urllib.parse
import boto3
from botocore.exceptions import ClientError

s3 = boto3.client('s3')
ALLOWED = ('.jpg', '.jpeg', '.png')
MAX_BYTES = 5 * 1024 * 1024

def lambda_handler(event, context):
    for record in event['Records']:
        bucket = record['s3']['bucket']['name']
        key = urllib.parse.unquote_plus(record['s3']['object']['key'])   # incoming/cat.jpg
        name = key.split('/')[-1]
        try:
            size = s3.head_object(Bucket=bucket, Key=key)['ContentLength']
        except ClientError:
            print(f'already handled {key}')       # the same event can arrive twice
            continue
        ok = name.lower().endswith(ALLOWED) and size <= MAX_BYTES
        target = ('photos/' if ok else 'rejected/') + name
        s3.copy_object(Bucket=bucket, Key=target, CopySource={'Bucket': bucket, 'Key': key})
        s3.delete_object(Bucket=bucket, Key=key)
        print(f"{'accepted' if ok else 'rejected'} {key} ({size} bytes) -> {target}")
```

It uses only `boto3`, which every Python Lambda function already has, so there is nothing extra to install.

## A3. How to find and define your own events

1. **Start from your user stories, not from the services.** For each story, ask what should happen *after* the user acts, without the user waiting for it. Those "after" moments are your events.
2. **Write each one as "When ___, then ___."** One event, one result. If the "then" part needs "and", it may be two functions: "check the photo **and** email the seller" is `check-photo` plus a later `notify-seller`.
3. **Name the event exactly.** Service, event type and filter: "S3, `ObjectCreated:Put`, prefix `incoming/`, suffix `.csv`". A vague event ("when data changes") cannot be configured.
4. **Check that it fits Lambda.** Short (well under 15 minutes), nobody waiting on the page for it, and all its input is in the event or in S3 and the database.
5. **Keep input and output apart.** Use different prefixes or different buckets, so the function's output never starts it again.
6. **Make a second run harmless.** S3 can deliver the same event more than once, so design the job so that running it twice gives the same result: check whether the work is already done, and write rows by a fixed key (the object key) rather than adding a new row each time.
7. **Decide what proves it worked.** Choose the log line and the place the result appears before you write the code. That is your test.
8. **Mark Now or Later honestly.** Build the Now events first. A Later event stays in the plan, so the design is ready when the course covers what it needs.

## A4. How to do it in the lab session

1. **Event hunt (20 min).** Each member takes some of your user stories. For each one, ask: *after the user does this, what should happen automatically, without the user waiting?* Write each answer as one sentence: "**When** ___ happens, **then** ___." For example: "When a user uploads a photo of an item, then its file name, size and upload time are saved with the item."
2. **Sort (10 min).** Put all the sentences together. Remove duplicates. For each one, name the AWS event that would start it. Mark it **Now** if it starts from an S3 event (as in Lab 6) and **Later** if it needs something not yet covered, such as an API request or a schedule.
3. **Choose (10 min).** Pick **one** Now event to build first. It should be small, testable in one session, and part of a minimum user story.
4. **Design (20 min).** Fill in section 3 of the report for that function, as ShopLink did in A2, including its name, its trigger and how you avoid an endless loop.
5. **Push (10 min).** The scribe commits the report on a branch, opens a pull request, and another member merges it.

## A5. Naming rules

Use these names everywhere: in the report, in the console and in Git. `<N>` is your team number on the course website (Team 3 → `team3`).

| What | Rule | Example |
|---|---|---|
| Lambda function | `team<N>-<verb>-<thing>`, lower case, words joined by `-` | `team3-record-upload` |
| Its code folder in Git | `lambda/<function name>/lambda_function.py` | `lambda/team3-record-upload/lambda_function.py` |
| Bucket | `team<N>-<purpose>-<Account ID>` (bucket names are global, so the account ID makes them unique, as in Lab 6) | `team3-uploads-123456789012` |
| Folder (prefix) inside a bucket | short, lower case, ends with `/` | `incoming/`, `done/` |
| CloudWatch log group | made by Lambda for you | `/aws/lambda/team3-record-upload` |
| Tag on every resource | `Project` = `team<N>` | `Project = team3` |
| Report pictures | `docs/lambda/images/NN-what.png` | `docs/lambda/images/02-trigger.png` |
| Git branch | `lambda-plan` | |

The verb says what the function does (`record`, `sort`, `count`, `check`, `archive`, `clean`), so anyone can tell its job from its name.

---

# Part B: The report (copy from here)

# Lambda Plan

- **Team:** (for example Team 3)
- **Project name:**
- **Team repository URL:**
- **Lab session date:**
- **Members present:**
- **Report written by:**

---

## 1. Our app and where Lambda fits

Two or three sentences: what the app does, and which kind of work in it should happen automatically in the background rather than on the web server while the user waits.

## 2. Event inventory

At least **four** rows, from at least two different user stories. One row per event.

| # | When ___ happens (the event) | Event source (service and event type) | Function name | Then ___ (what the function does) | Result goes to | Now / Later |
|---|---|---|---|---|---|---|
| 1 | A user uploads a photo of an item | S3 `team3-uploads-…`, `PUT` in `incoming/` | `team3-record-upload` | Saves the file's name, size and upload time | The `team3-items` DynamoDB table | Now |
| 2 | | | | | | |
| 3 | | | | | | |
| 4 | | | | | | |

(Delete the example row 1, or keep it if it is really yours.)

## 3. The first function we will build

| Item | Our answer |
|---|---|
| Function name | |
| User story it serves | |
| Trigger | Bucket: ___ · Event type: ___ · Prefix filter: ___ · Suffix filter: ___ |
| What it reads from the event | for example the bucket name and the object key (`event['Records'][0]['s3']`) |
| What it does, step by step | 1. ___ 2. ___ 3. ___ |
| What it writes, and where | |
| Runtime | Python 3.12 |
| Execution role | `LabRole` |
| Memory and timeout | ___ MB, ___ seconds (and why that is enough) |
| What it writes to CloudWatch Logs | the line that proves it ran, for example `recorded incoming/cat.jpg (52 KB)` |
| What happens if it fails | |

### Loop check

In Lab 6 the function wrote into the same bucket that started it, and only the `PUT` trigger kept it from starting itself again. Answer for your function:

- Does it write into the bucket that triggers it? **Yes / No**
- If yes, what stops its own output from starting it again? (a different bucket, a prefix filter such as `incoming/` with output in `done/`, or only the `PUT` event type)

## 4. Event flow

Draw the flow from the user's action to the final result: the user, the service where the event happens, the function, and where the result lands. Hand-drawn and photographed is fine.

![Event flow for the first function](images/01-event-flow.png)

## 5. Test plan

| # | What we do | What we expect to see |
|---|---|---|
| 1 | Upload `test.jpg` to `incoming/` | A new row in the table with the file's name and size, and one log line in CloudWatch |
| 2 | Upload a file the function should ignore (wrong type, or wrong folder) | The function does not run, or logs that it skipped the file |
| 3 | | |

## 6. Evidence (if you built a prototype today)

Leave out this section if you did not build anything yet, and say so in one line.

![The function's overview showing its S3 trigger](images/02-trigger.png)

![CloudWatch Logs showing one run of the function](images/03-log.png)

## 7. Who did what

| Member | Part of the work today |
|---|---|
| | |
| | |
| | |
| | |

## 8. Questions

Answer in two to four sentences each, about your own app.

1. Why is the work of your first function better done by a Lambda function than by the code on your EC2 web server?
2. Choose one event from your table that would **not** suit Lambda, or that you marked Later. Why not, or what is missing?
3. Fifty users upload a file in the same minute. What does Lambda do, and what would your EC2 web server have to do to handle the same work itself?

---

## Before the leader sends

- [ ] Every name follows the naming rules above.
- [ ] The event inventory has at least four rows from at least two user stories.
- [ ] Section 3 is complete, including the loop check.
- [ ] Every picture shows in the Workspace tab of the course website.
- [ ] The pull request is merged into `main`.
- [ ] The Lab 6 resources are deleted, and any prototype function and bucket are either deleted or named by the rules above.
