# Capstone Task 1: Proposal and architecture design

A team report in two parts:

- **Part A: read first.** How to design your architecture in the Archboard editor, how to keep the diagram in your repository, and how to show it in a Markdown report. Do not copy it.
- **Part B: the report.** Copy everything under the Part B heading to `docs/proposal/proposal.md` in your **team repository**. The diagram goes in `docs/architecture/architecture.svg` and any other picture in `docs/proposal/images/`. Push through a pull request that another member reviews and merges. On the course website, open **Team → Milestones → Task 1**, press **Check the repository** and fix anything marked **Fix**. Then the team leader presses **Send**. The send records the repository's latest commit, so merge everything before the leader sends.

Task 1 is the Week 12 proposal from the capstone brief, in two or three pages. The diagram and the reasons for it matter more than the length.

---

# Part A: Read first

## A1. Why the diagram is a file in your repository

The architecture diagram is not a picture you draw once for the report. It is the plan your team builds from, and it changes as you build: every progress report and the final README show its current state. So you keep it the way you keep code, as a file in Git:

- **One file is both the picture and the diagram.** The editor exports an SVG picture that also carries the diagram inside it. GitHub, VS Code and the course website show it as a picture, and the editor opens the same file again so you can keep editing.
- **Git keeps every version.** Each send pins a commit, so the course website can show the diagram exactly as it was when you sent Task 1, even after you change it.
- **Anyone in the team can open it.** The editor needs no account. Your work in the editor stays in that browser only, so the file in the repository is the team's real copy.

## A2. A worked example: ShopLink

ShopLink is the small marketplace from the Lambda plan. Its team drew this diagram in the editor and saved it as `docs/architecture/architecture.svg`. The picture below is that file. Open it in the editor (A5) to see how it is made.

![ShopLink's architecture, drawn in the Archboard editor](figures/shoplink-architecture.svg)

What the diagram makes clear at a glance:

- **Where each part runs.** The load balancer and the API servers are inside the VPC. The servers sit in private subnets, one in each Availability Zone. S3, DynamoDB and Lambda are regional services outside the VPC.
- **Two Availability Zones.** If `us-east-1a` fails, `shop-api-b` still answers through the load balancer.
- **Every block has a name from the naming rules** (`shop-` here, `team<N>-` for you) and **a real AWS service**: the small label under each name (EC2, DynamoDB, Lambda) comes from the block's Technology setting.
- **Labelled connections.** Each arrow points the way the request or event goes, and its label says what travels on it: pages, the API, items, photos. The S3 event to Lambda is an **Async** connection, not a request.

## A3. Draw your architecture

1. Open the editor at <https://archboard.rathpisey.site/app/>. It starts with a sample diagram: choose **File → Blank** (under "New from template") for an empty canvas, or start from **3-tier web app** and change it.
2. Type your app's name in the title box at the top.
3. **Zones first.** From **Zones** in the list on the left, add a **Network** (your VPC), two **Failure zones** (your two Availability Zones) inside it, then a **Public subnet** and a **Private subnet** inside each Availability Zone. Drag a zone by its name tab; whatever is inside moves with it.
4. **Blocks.** Type a service in **Search technologies** (for example `EC2`, `DynamoDB` or `Lambda`) and drag it onto the canvas, into the zone where it runs. Select a block to rename it. Its **Technology** setting shows which AWS service it is.
5. **Connections.** Select a block, press **Connect to…**, then click the block the request or event goes to. Click the connection to give it a **Label** and to choose **Request**, **Async** (an event or a queue) or **Data**.
6. Press **Notes** to write two or three sentences about the design. They are saved in the diagram.
7. Use **Flat** to check the layout from above, and **3D** for the picture. **Auto-layout** tidies the blocks; **Ctrl+Z** undoes anything.

Your diagram must show at least:

| Part | What to draw |
|---|---|
| Users | Who uses the app (a Users block) and where their requests enter |
| Network | Your VPC, two Availability Zones, public and private subnets |
| Compute | The load balancer, and the instances in two Availability Zones |
| Data | Your database, and the S3 bucket(s) for files or the website |
| Events | At least one Lambda function and the event that starts it (from your Lambda plan) |
| Names | Every block named by the naming rules: `team<N>-<purpose>` |

## A4. Save it in the repository and show it in the report

1. In the editor, choose **File → Export SVG picture**. Your browser downloads a `.svg` file named after the diagram.
2. Rename it `architecture.svg` and put it in `docs/architecture/` in your team repository.
3. In `docs/proposal/proposal.md`, show it with a normal Markdown picture. The path is relative to the report:

   ```markdown
   ![Architecture diagram](../architecture/architecture.svg)
   ```

   In the `README.md` at the root of the repository, the same picture is:

   ```markdown
   ![Architecture diagram](docs/architecture/architecture.svg)
   ```

4. Commit, push, and open the file on GitHub: the picture shows in the report. On the course website, the **Workspace** tab shows it too, with **Explore the diagram** to turn it and zoom in.

Use **Export SVG picture**, not **Export PNG picture**: a PNG is only a picture and cannot be opened in the editor again. The course website's check marks a PNG or a hand-drawn SVG as **Fix**.

## A5. Change the diagram later

1. Pull the latest commit.
2. In the editor, choose **File → Open a file (JSON or SVG)…** and pick `docs/architecture/architecture.svg`.
3. Change it, then **File → Export SVG picture** again and replace the file with the same name.
4. Commit with a message that says what changed ("Add the CloudFront distribution"), push, open a pull request.

**One member changes the diagram at a time.** Git cannot merge two versions of a picture: if two members change it on two branches, one change is lost. The member who owns the diagram (usually Infrastructure, see the roles in the brief) makes the changes, and the others ask for them in the pull request or in the weekly update.

## A6. Before the leader sends

On the course website, open **Team → Milestones → Task 1** and press **Check the repository**. Any member can do this, as often as needed. It collects the repository and checks, at its latest commit:

| File | Ready when |
|---|---|
| `docs/proposal/proposal.md` | It is there, it shows the diagram, and every picture it shows is in the repository |
| `docs/architecture/architecture.svg` | It was exported by the editor (it carries the diagram) and has blocks in it |

Names must match exactly, letter case too (`Proposal.md` is not `proposal.md`). Fix what the check marks **Fix** or **Check**, push, and check again. When everything is **Ready**, the leader presses **Send**. The check is repeated at the commit the send pins and kept with the send. A send can be replaced by a new version until the milestone is marked.

## A7. Naming rules

Use these names everywhere: in the diagram, in the console and in Git. `<N>` is your team number on the course website (Team 3 → `team3`).

| What | Rule | Example |
|---|---|---|
| Block in the diagram | the resource's name in AWS: `team<N>-<purpose>` | `team3-alb`, `team3-items`, `team3-check-photo` |
| VPC, subnets | `team<N>-vpc`, `team<N>-<public or app>-<a or b>` | `team3-public-a`, `team3-app-b` |
| The diagram | `docs/architecture/architecture.svg` | |
| The report | `docs/proposal/proposal.md`, its pictures in `docs/proposal/images/` | `docs/proposal/images/01-cost-estimate.png` |
| Git branch | `proposal` | |

---

# Part B: The report (copy from here)

# Proposal and Architecture Design

- **Team:** (for example Team 3)
- **App name:**
- **Team repository URL:**
- **Report written by:**
- **Date:**

## 1. The problem and the users

Three to five sentences: what problem the app solves, who uses it, and why it should run in the cloud rather than on one computer.

## 2. Features

### Minimum features (we commit to these)

Three to five user stories. Each one must work end to end in the demo.

| # | User story | How we will show it works in the demo |
|---|---|---|
| 1 | As a ___, I want to ___ so that ___. | |
| 2 | | |
| 3 | | |

### Stretch goals (only after the minimum works)

-
-

## 3. Architecture

![Architecture diagram](../architecture/architecture.svg)

### How a request moves through it

Follow user story 1 through the diagram, one step per line, using the block names.

1. The user's browser sends ___ to `team<N>-___`.
2.
3.

### Design decisions

At least three decisions. For each: what you chose, why, and what you give up.

| Decision | Why | What we give up |
|---|---|---|
| Two Availability Zones | | |
| The database in private subnets | | |
| | | |

### If one Availability Zone fails

Two or three sentences: what in your diagram stops working, and what keeps running.

## 4. AWS services

One row per AWS service in the diagram.

| Service | Block name(s) in the diagram | What it does in our app | Why this service (one line) |
|---|---|---|---|
| | | | |

## 5. Cost estimate

Make the estimate in the AWS Pricing Calculator (Lab 8) for **one month** of the demo setup, in `us-east-1`.

- **Shared link to the estimate:**
- **Monthly total (USD):**
- **The three most expensive items:**

| Item | Settings | Monthly cost (USD) |
|---|---|---|
| | | |

![Pricing Calculator estimate summary](images/01-cost-estimate.png)

Each Learner Lab account has 50 USD. Which resources must you delete or stop at the end of every session to stay within it?

## 6. Team and roles

| Member | Student ID | Role | Owns in the diagram | Backup for |
|---|---|---|---|---|
| | | Infrastructure | VPC, subnets, load balancer, instances | |
| | | Backend | API, database, Lambda function | |
| | | Frontend | Website, how it calls the API | |
| | | Quality and documents | The diagram file, README, this report | |

## 7. Risks

Something that could stop you from finishing, for example a service the Learner Lab does not allow, or a part only one member understands.

| Risk | What we will do if it happens |
|---|---|
| | |

## 8. Plan until the next milestone

| Task | Owner | Done when | Due |
|---|---|---|---|
| | | | |

## AI note (optional)

One suggestion an AI tool gave the team and how you checked it.

---

## Before the leader sends

- [ ] The diagram was exported from the editor with **Export SVG picture** and is at `docs/architecture/architecture.svg`.
- [ ] The diagram shows everything in the table in A3, and every block is named by the naming rules.
- [ ] The report and the diagram show on GitHub.
- [ ] **Check the repository** on the course website shows every file as **Ready**.
- [ ] Every member has read this report and agrees with it.
- [ ] Everything is merged and pushed: the send pins the latest commit.
