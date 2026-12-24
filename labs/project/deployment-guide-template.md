# Deployment Guide

How to build this system from nothing in an AWS Academy Learner Lab, check it, and take it down again. Written so that another team can follow it without asking us.

- **Team:** (for example Team 3)
- **App name:**
- **Last tested:** by ____ on ____, in ____ minutes

![Architecture diagram](architecture/architecture.svg)

## 1. What you need

| Tool | Version we used | How to check |
|---|---|---|
| Terraform | | `terraform -version` |
| AWS CLI | | `aws --version` |
| Docker | | `docker --version` |

Region: `us-east-1`. Credentials: Learner Lab, **AWS Details → AWS CLI: Show**, copied into `~/.aws/credentials`.

## 2. Get the code

```bash
git clone <our repository>
cd <folder>
```

## 3. Build and push the image

Write every command, ready to copy.

```bash

```

## 4. Settings

Create `infra/terraform.tfvars`. It is not in Git.

| Name | Meaning | Example |
|---|---|---|
| `prefix` | | `team3` |
| `image` | | |

## 5. Create everything

```bash
cd infra
terraform init
terraform apply
```

- **You should see:** `Apply complete! Resources: ___ added`.
- **Time:** about ___ minutes, then ___ minutes until the servers are healthy.
- **The address:** the output `app_url`.

## 6. Load the demo data

```bash

```

## 7. Check that it works

| # | Do this | You should see |
|---|---|---|
| 1 | | |
| 2 | | |
| 3 | | |

## 8. Release a new version, and go back

```bash

```

## 9. Take it down

```bash
cd infra
terraform destroy
```

What is left afterwards, and how to delete it:

## 10. Problems we had

| What we saw | Why | What we did |
|---|---|---|
| | | |
