# Capstone Progress Report 3: rebuilt, tested and frozen

**What this report proves:** your system does not depend on one person or one laptop. A member who did not write the deployment guide built everything from it, in their own Learner Lab. From this deadline on, **no new features**: only fixes, documents, the video and the demo.

1. Copy this template to `docs/progress/report-3.md` in your team repository. Put the screenshots in `docs/progress/images/` with the file names below.
2. Merge through a pull request. In **Team → Milestones → Progress report 3**, choose **Check the repository**, then the leader chooses **Send**.

- **Team:**
- **App name:**
- **Report written by:**
- **Overall status:** Ready / Ready with gaps / Not ready (keep one, delete the others)

---

## 1. The rebuild

Choose a member who has not deployed before. They clone the repository into a new folder, open `docs/deployment-guide.md`, and do only what it says. The others watch and say nothing. Write down every question.

| | |
|---|---|
| Rebuilt by | |
| In the Learner Lab of | |
| Commit used | |
| Started, finished | ____ to ____ (____ minutes) |
| Result | Worked / Worked with help / Did not work |

![The app, rebuilt: another address than in report 2](images/31-rebuilt-app.png)

![The end of terraform apply in the second account](images/32-rebuilt-apply.png)

| Where they got stuck | What we changed in the guide |
|---|---|
| | |

## 2. Tests

Test the app like a visitor who does not know it. At least two tests are things that should **not** work.

| # | What we did | What we expected | What happened | Fixed in (commit) |
|---|---|---|---|---|
| 1 | | | | |
| 2 | | | | |
| 3 | An empty form | An error message | | |
| 4 | A file of the wrong type | Rejected | | |
| 5 | One server terminated while two people use the app | No error for the visitor | | |

## 3. Frozen

- **Features in the final version:** (the numbers of the user stories)
- **Left out, and why:**
- **Known problems we will not fix:**

## 4. Architecture, final version

![Architecture diagram](../architecture/architecture.svg)

- [ ] The diagram, the Terraform files and the README say the same.

## 5. Documents

| Document | State | Read by a member who did not write it |
|---|---|---|
| `README.md` | | |
| `docs/deployment-guide.md` | | |
| `docs/api.md` | | |

## 6. Demo and video

- **Who presents what:** (everyone speaks, and everyone can explain the whole architecture)
- **Rehearsed on:** ____, it took ____ minutes
- **Video script:** (one line for each part of the [video guide](video.md))
- **If the live demo fails:**

## 7. Who did what

| Member | Work done this period | Evidence (links to commits or pull requests) |
|---|---|---|
| | | |
| | | |
| | | |

## 8. Questions

Answer in two to four sentences each, about your own system.

1. What did the rebuild show you that you did not know before?
2. A thousand visitors arrive at once. Which part of your system reaches its limit first, and how would you find out?
3. What does your system cost for one month if it runs all the time, and which one change would save the most?

---

## Before the leader sends

- [ ] The rebuild was done by a member who had not deployed before.
- [ ] Every image shows in the Workspace tab of the course website.
- [ ] **Check the repository** shows every file as **Ready**.
- [ ] `terraform destroy` was run in **both** accounts.
