# Proposal and Architecture Design

- **Team:** (for example Team 3)
- **App name:**
- **Team repository URL:**
- **Report written by:**
- **Date:**

## 1. The problem and the users

In three to five sentences, describe the problem, who faces it and why the app needs cloud infrastructure.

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

<!-- Required: replace YOUR_ARCHBOARD_SHARE_URL with the link from Share > Create read-only link > Copy link. Keep both lines below. -->
[Explore the architecture in Archboard](YOUR_ARCHBOARD_SHARE_URL)

![Architecture diagram](../architecture/architecture.svg)

### How a request moves through it

Follow user story 1 through the diagram, one step per line, using the block names.

1. The user's browser sends ___ to `team<N>-___`.
2. `team<N>-___` reads or writes ___ in `team<N>-___`.
3. The user sees ___.

**Event flow.** When ___ happens in `team<N>-___`, it triggers the Lambda function `team<N>-___`, which ___.

### Design decisions

At least three decisions. For each: what you chose, why, and what you give up.

| Decision | Why | What we give up |
|---|---|---|
| Two Availability Zones | | |
| Database choice and access | | |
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

- [ ] The read-only Archboard link opens in a private window without signing in and shows the same version as the SVG.
- [ ] The diagram was exported from the editor with **Export SVG picture** and is at `docs/architecture/architecture.svg`.
- [ ] The SVG reopens in Archboard with editable blocks. The network, compute, data and event paths match our report.
- [ ] GitHub shows the diagram and cost screenshot. Explore the diagram opens in the course workspace.
- [ ] **Check the repository** on the course website shows every file as **Ready**.
- [ ] Every member has read this report and agrees with it.
- [ ] The reviewed pull request is merged. The leader will send the latest commit.
