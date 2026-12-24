# Final submission

The final submission is one commit of your team repository, the link to your video in it, and your slides or poster. The deadline is in **Team → Milestones → Final submission**.

## What you hand in

| Part | Where | Ready when |
|---|---|---|
| Source code | `app/`, `lambda/` | It is the version you demonstrate |
| Infrastructure | `infra/` | `terraform apply` creates the whole system |
| Pipeline, if you built one (stretch goal) | its file, for example `buildspec.yml` | It has deployed the version you demonstrate |
| README | `README.md` | See below |
| Architecture diagram | `docs/architecture/architecture.svg` | It shows what Terraform creates |
| API documentation | `docs/api.md` | Every endpoint, with an example that works |
| Deployment guide | `docs/deployment-guide.md` | A member who did not write it has built the system from it (report 3) |
| Video | the link in `docs/demo/video.md` | It opens in a private window ([video guide](video.md)) |
| Slides or poster | PDF, uploaded with the send | |
| Peer review | **Team → Peer review**, each member | You have rated every other member |

The app does not have to stay online after your demo. The video and the deployment guide prove that it runs.

## Your repository at the end

```text
README.md
app/                           ← code and Dockerfile
infra/                         ← Terraform files and .terraform.lock.hcl
lambda/<function name>/lambda_function.py
docs/
├── api.md
├── deployment-guide.md
├── architecture/architecture.svg
├── demo/video.md
├── progress/report-1.md, report-2.md, report-3.md, images/
└── proposal/proposal.md, images/
.gitignore
```

## The README

It is the first thing anybody reads. One screen is enough:

1. **What it is:** the name, one sentence, and one screenshot.
2. **The diagram:** `![Architecture diagram](docs/architecture/architecture.svg)`, and three sentences about it.
3. **Run it:** on your own computer in a few commands, and the link to `docs/deployment-guide.md` for AWS.
4. **Links:** the video, the API documentation, the Archboard diagram.
5. **Who did what:** one line for each member.
6. **What we would improve,** and what does not work.

## The API documentation

For each endpoint in `docs/api.md`:

````markdown
### POST /api/items

Adds an item.

| Field | Type | Required | Meaning |
|---|---|---|---|
| `title` | text | yes | at most 80 characters |
| `price` | whole number | yes | in USD |

```bash
curl -X POST $APP_URL/api/items -H "Content-Type: application/json" -d '{"title": "Lamp", "price": "12"}'
```

`201` with the new item. `400` if a field is missing.
````

Try every example once against the deployed app.

## Look for secrets, also in old commits

A key that was committed once stays in the history, even when the file is gone today. From the top of the repository:

```bash
git log --all --oneline -- '*.pem' '*.tfstate' '*.tfvars' '.env'
git log --all --oneline -G'(AKIA|ASIA)[0-9A-Z]{16}'
```

Both must print nothing. Found a key? Make it useless first: end the Learner Lab session, or change the password. Then tell your instructor.

## Send it

1. **Merge** every pull request into the default branch. No open branch is part of the submission.
2. **Clone into a new folder** and open the README there. What is missing now is missing for everybody.
3. In **Team → Milestones → Final submission**, choose **Check the repository**. Fix what does not show **Ready**, then check again.
4. The **leader** adds the slides or poster as a PDF and chooses **Send**. The site records the latest commit.
5. **Open the version you sent.** Is it the right commit? Do the pictures show? Does the video link open?
6. Something wrong before the deadline? Fix it and send again. The latest version counts, and earlier ones stay on record.
7. Every member fills in **Team → Peer review**.

Send a first version a day early. The last hour is for small corrections, not for your first try.

## The demo

About ten minutes for each team, then questions. Your instructor announces the day and the order.

- **One hour before:** start the lab, `terraform apply`, load the demo data, and check two healthy targets.
- **Show** the app first, then the architecture, then one decision and its trade-off.
- **Everyone speaks,** and everyone can be asked about every part.
- **If it fails,** say what you see, play the video from that point, and go on.
- **Afterwards:** `terraform destroy`, and check that nothing is left.
