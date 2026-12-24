# Capstone Progress Report 2: the app is deployed

**What this report proves:** anyone can open your app at a public address, and Terraform creates the whole system from your repository. **Its deadline is also the deployment deadline.**

1. Follow the **[deployment guide](deploy.md)**.
2. Copy this template to `docs/progress/report-2.md` in your team repository. Put the screenshots in `docs/progress/images/` with the file names below.
3. Start `docs/deployment-guide.md` from its [template](deployment-guide-template.md).
4. Merge through a pull request. In **Team → Milestones → Progress report 2**, choose **Check the repository**, then the leader chooses **Send**.

- **Team:**
- **App name:**
- **Period covered:** from ____ to ____
- **Report written by:**
- **Overall status:** On track / At risk / Behind (keep one, delete the others)

---

## 1. Summary

Three to five sentences: what works at the public address, what does not work yet, and what changed since report 1.

- **Address at the time of the screenshots:** `http://`
- **Applied by:** ____ in the Learner Lab of ____ on ____
- **Commit that was deployed:**
- **Image tag that was deployed:**

## 2. Minimum features

Copy the table from report 1 and bring it up to date. The goal of this report is *Deployed on AWS* for every minimum story.

| # | User story | Status | Evidence (commit, pull request or screenshot) |
|---|---|---|---|
| 1 | | | |
| 2 | | | |
| 3 | | | |

## 3. Evidence from AWS

Under each screenshot, write one or two sentences: what it shows, and how you know it works. If something does not work yet, keep the heading, leave out the image, and write what is missing and when it will be done.

### The app at its public address

![The app in a browser, the load balancer's address visible](images/21-app.png)

### Two healthy servers

![Target group: two healthy targets in two Availability Zones](images/22-targets.png)

### Data in the database

![A record made in the app, seen in the database console](images/23-data.png)

### The event and its function

![CloudWatch Logs: the line your function writes](images/24-function-log.png)

### Created by Terraform

![The end of terraform apply, with the number of resources and the outputs](images/25-apply.png)

![terraform plan straight after it: No changes](images/26-plan.png)

### One server lost

![The app still answers while one target is unhealthy or missing](images/27-server-lost.png)

What did you do, how long did it take until two servers were healthy again, and what did a visitor notice?

## 4. Architecture now

![Architecture diagram](../architecture/architecture.svg)

Bring the diagram up to date in Archboard first, so that it shows what Terraform creates.

| Change since report 1 | Why |
|---|---|
| | |

## 5. From the diagram to the files

| Block in the diagram | Terraform resource | File |
|---|---|---|
| `team<N>-alb` | `aws_lb.app` | `infra/app.tf` |
| | | |

**Still made by hand:** (list it, and say when it moves into the files)

## 6. Cost and security

- **Spent so far in the demo account (USD):**
- **Destroyed after the last session:** yes / no, checked by ____
- [ ] No keys, passwords, state files or `.tfvars` in the repository or in its history.
- [ ] Servers accept traffic only from the load balancer, the database only from the servers.
- [ ] The app has no access keys: it uses `LabInstanceProfile` and `LabRole`.

## 7. Who did what

| Member | Work done this period | Evidence (links to commits or pull requests) |
|---|---|---|
| | | |
| | | |
| | | |

## 8. Problems, and the plan until report 3

| Problem or open work | Owner | Done when | Due |
|---|---|---|---|
| | | | |

## 9. Questions

Answer in two to four sentences each, about your own system.

1. Follow one request from the browser to the database and back. Which security group does it pass at each step?
2. What was the hardest step to turn from the console into Terraform, and what did you learn from it?
3. You release a version with a bug. Which commands bring the old version back, and how long does it take?

---

## Before the leader sends

- [ ] Every member has opened the app at its public address.
- [ ] Every image shows in the Workspace tab of the course website.
- [ ] `docs/deployment-guide.md` has sections 1 to 5, tried by the person who deployed.
- [ ] **Check the repository** shows every file as **Ready**.
- [ ] `terraform destroy` was run after the screenshots.
