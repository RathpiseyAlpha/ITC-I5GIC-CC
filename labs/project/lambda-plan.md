# Capstone: Lambda Plan

A team report. Copy this template to `docs/lambda/lambda-plan.md` in your **team repository**. Put its pictures in `docs/lambda/images/` and any function code in `lambda/<function-name>/lambda_function.py`. Push through a pull request that another member reviews and merges. Then the team leader opens **Team → Milestones → Lambda plan** on the course website and presses **Send**: the send records the repository's latest commit, so merge everything before the leader sends.

The goal is to find the events in **your own app** that a Lambda function should handle, and to design the first one in enough detail to build it. Use what you did in Lab 6: an event in one AWS service (an upload to S3) starts a Lambda function, which does one job and writes to CloudWatch Logs.

## How to do it in the lab session

1. **Event hunt (20 min).** Each member takes some of your user stories. For each one, ask: *after the user does this, what should happen automatically, without the user waiting?* Write each answer as one sentence: "**When** ___ happens, **then** ___." For example: "When a user uploads a photo of an item, then its file name, size and upload time are saved with the item."
2. **Sort (10 min).** Put all the sentences together. Remove duplicates. For each one, name the AWS event that would start it. Mark it **Now** if it starts from an S3 event (as in Lab 6) and **Later** if it needs something not yet covered, such as an API request or a schedule.
3. **Choose (10 min).** Pick **one** Now event to build first. It should be small, testable in one session, and part of a minimum user story.
4. **Design (20 min).** Fill in section 3 for that function, including its name, its trigger and how you avoid an endless loop.
5. **Push (10 min).** The scribe commits the report on a branch, opens a pull request, and another member merges it.

## Naming rules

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
