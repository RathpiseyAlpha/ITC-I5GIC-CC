# Capstone Progress Report 1: the core works

**What this report proves:** your most important user story works, and the first tiers of your design run on AWS.

1. Copy this template to `docs/progress/report-1.md` in your **team repository**. Put the screenshots in `docs/progress/images/` with the file names below.
2. Work on a branch, open a pull request, and let another member review and merge it.
3. In **Team → Milestones → Progress report 1**, choose **Check the repository**. When both files show **Ready**, the leader chooses **Send**. The site records the latest commit. A push alone does not submit your work.

This report covers the work since the proposal. It does not replace the weekly updates (Done, Next, Blocked) on the Team page: keep posting those.

You may still build by hand in the console for this report. From report 2 on, the system comes from Terraform (see the [deployment guide](deploy.md)).

- **Team:** (for example Team 3)
- **Project name:**
- **Team repository URL:**
- **Period covered:** from ____ to ____
- **Report written by:**
- **Overall status:** On track / At risk / Behind (keep one, delete the others)

---

## 1. Team and roles

| Member | Student ID | Role | Backup for |
|---|---|---|---|
| | | Infrastructure | |
| | | Backend | |
| | | Frontend | |
| | | Quality and documents | |

## 2. Summary

Three to five sentences: what works now, what does not work yet, and whether you will finish the minimum requirements on time.

## 3. Minimum features

List the minimum user stories from your proposal. Status is one of: Not started, In progress, Works locally, Deployed on AWS.

| # | User story | Status | Evidence (commit, pull request or screenshot) |
|---|---|---|---|
| 1 | As a ___, I want to ___ so that ___. | | |
| 2 | | | |
| 3 | | | |
| 4 | | | |

## 4. Architecture now

![Current architecture diagram](../architecture/architecture.svg)

This is the diagram file from Task 1. Bring it up to date in the editor first (open `docs/architecture/architecture.svg`, change it, export it again with **File → Export SVG picture**). The send pins the commit, so the proposal keeps the diagram as it was then.

What changed since the proposal, and why. Write "No change" if nothing changed.

| Change | Why |
|---|---|
| | |

## 5. AWS services

One row per AWS service in your diagram. Status is one of: Planned, Built in the demo account, Tested.

| Service | What it does in our app | Status | Section in `docs/build-steps.md` |
|---|---|---|---|
| | | | |

## 6. Evidence from AWS

One screenshot for each item. Under each screenshot, write one or two sentences: what it shows and how you know it works. If an item does not work yet, keep the heading, leave out the image, and write what is missing and when it will be done.

### Website

![Website open in a browser, address bar visible](images/02-website.png)

### API call

![An API request and its response, in Postman or the browser](images/03-api-response.png)

### Load balancer targets

![Target group with healthy targets in two Availability Zones](images/04-target-health.png)

### Data in the database

![A record written by the app, seen in the database console](images/05-database.png)

### Event-triggered function

![The function's log showing it ran after an event](images/06-event-function.png)

### Security groups

![The inbound rules of the instances' security group, showing the load balancer's group as the source](images/07-security-groups.png)

## 7. Build steps

Whatever you built by hand in the console goes into `docs/build-steps.md`, so that any member can rebuild it: one section per resource, in order, with its name and every setting that is not the default. For report 2 you turn these steps into Terraform files.

- **Resources built but not yet in the build steps:**
- **Last rebuild of a tier from the build steps alone:** tier ____, date ____, done by ____, took ____ minutes.
- **What was missing or wrong in the steps, and the fix:**

## 8. Cost and the Learner Lab

| Member | Learner Lab spend so far (USD) |
|---|---|
| | |
| | |

- **Demo account (whose Learner Lab):**
- **Resources that cost money every hour while they exist** (for example the load balancer, running instances, a NAT gateway, a running database):

- [ ] Every resource name starts with `team<N>-` and has the tag `Project = team<N>`.
- [ ] Our shutdown list is in `docs/network.md`, and we run it at the end of every session.

## 9. Security

- [ ] No keys, passwords, `.pem` files or `.env` files are in the repository (`.gitignore` covers them).
- [ ] The database is in a private subnet and is not reachable from the internet.
- [ ] Only the load balancer's security group is open to `0.0.0.0/0`; the others accept only the group in front of them (table in `docs/network.md`).
- [ ] Instances and functions use `LabRole` or `LabInstanceProfile`, not access keys.

If a box stays unticked, say why and when it will be fixed:

## 10. Who did what

Write each member's own work in this period. It must match the commit history and the pull requests.

| Member | Work done this period | Evidence (links to commits or pull requests) |
|---|---|---|
| | | |
| | | |
| | | |
| | | |

## 11. Problems and blockers

| Problem | What we tried | Help we need |
|---|---|---|
| | | |

## 12. Plan until the next report

| Task | Owner | Done when | Due |
|---|---|---|---|
| | | | |

## 13. Risks

Something that could stop you from finishing, for example a service the Learner Lab does not allow, or a part only one member understands.

| Risk | What we will do if it happens |
|---|---|
| | |

## 14. Questions

Answer in two to four sentences each, about your own system.

1. Which design decision since the proposal had the biggest trade-off? What did you gain, and what did you give up?
2. If one Availability Zone failed right now, what in your system would stop working, and what would keep running?
3. Which resource in your system would cost the most if you forgot to run the shutdown list for a week, and how does your design limit that risk?

## AI note (optional)

One suggestion an AI tool gave the team and how you checked it.

---

## Before the leader sends

- [ ] Every member has read this report and agrees with it.
- [ ] Every image shows in the Workspace tab of the course website (file names exactly as above).
- [ ] The pull request is merged, and **Check the repository** shows both files as **Ready**. The send pins the latest commit.
- [ ] The shutdown list was run after the screenshots were taken.
