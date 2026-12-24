# Deploy your app on AWS

This guide takes your app from your computer to a public address: packaged as an image, described in Terraform, running on two servers behind a load balancer. The deadline is the one of **Progress report 2** in **Team → Milestones**.

ShopLink, the marketplace from Task 1, is the worked example. All its files are in [`deploy-example/`](https://github.com/RathpiseyAlpha/ITC-I5GIC-CC/tree/main/labs/project/deploy-example). Copy what you need, then change it until it matches **your** diagram. Everything in it comes from Labs 2, 4, 6, 7, 9 and 10.

## What "deployed" means

Your app is deployed when all five are true:

1. Anyone can open it at the load balancer's address, `http://team<N>-alb-….us-east-1.elb.amazonaws.com`.
2. At least two servers, in two Availability Zones, are **Healthy** in the target group.
3. Data survives: add something, replace a server, and it is still there.
4. One event starts your Lambda function, and its log shows it.
5. `terraform apply` creates all of it from the files in your repository. Nothing was added by hand.

![ShopLink's architecture](figures/shoplink-architecture.svg)

The example leaves out two blocks of this diagram: `shop-cdn` (CloudFront) and `shop-web` (the bucket with the website). Its two servers send the pages themselves, so one address is enough. If your diagram has these blocks, add them to your files. If you decide to build without them, take them out of your diagram.

## Before you start

- **One member applies at a time**, in one Learner Lab account (your *demo account*). Terraform's state file is on that member's computer. A second member who applies in the same account creates everything twice.
- **Terraform and the AWS CLI** are installed (Lab 10).
- **Fresh credentials.** Start the Learner Lab, open **AWS Details → AWS CLI: Show**, and copy the block into `~/.aws/credentials`. They end with the session: copy them again next time. Check them:

  ```bash
  aws sts get-caller-identity
  ```

- **No role of your own.** The Learner Lab does not let you create IAM roles. Servers use `LabInstanceProfile`, functions use `LabRole`.
- **A `.gitignore` in the team repository** with at least the lines of [this one](deploy-example/.gitignore). The state file, credentials and `.tfvars` never go to Git. `.terraform.lock.hcl` does.

## Step 1: Make the app ready to move

An app that runs only on your laptop has settings written in its code. Move them out.

| Check | Why |
|---|---|
| Table names, bucket names and passwords come from environment variables | The same image runs in every account |
| No access keys anywhere: boto3 and the AWS SDKs find the server's role by themselves | Keys in an image or in Git are stolen keys |
| The server listens on `0.0.0.0`, not on `127.0.0.1` | Otherwise only the container itself can reach it |
| `GET /health` answers 200 without using the database | The load balancer decides with it which servers get visitors |
| Nothing is kept on the server's disk or in its memory: data goes to the database, files go to S3 | The next request may reach another server |

ShopLink's [`app/app.py`](deploy-example/app/app.py) and [`app/Dockerfile`](deploy-example/app/Dockerfile) do all of this in about 50 lines.

## Step 2: Build the image and push it to ECR

Create the repository once. It is not in the Terraform files, so `terraform destroy` does not delete your images.

```bash
TEAM=team3                          # your team
export AWS_REGION=us-east-1
ACCOUNT=$(aws sts get-caller-identity --query Account --output text)
REGISTRY=$ACCOUNT.dkr.ecr.$AWS_REGION.amazonaws.com
aws ecr create-repository --repository-name $TEAM-app

aws ecr get-login-password | docker login --username AWS --password-stdin $REGISTRY
docker build --platform linux/amd64 -t $REGISTRY/$TEAM-app:v1 app/
docker push $REGISTRY/$TEAM-app:v1
echo $REGISTRY/$TEAM-app:v1
```

Keep the last line: Terraform needs it.

- **Give every version its own tag** (`v1`, `v2`, …), never `latest`. The tag says which code is running, and going back means naming the old tag.
- `--platform linux/amd64` matters on a Mac with an M chip: without it the container stops at once on a `t2.micro`.
- No Docker on your computer? Build on an EC2 instance, as in Lab 9.

## Step 3: Describe the infrastructure

Put the files in `infra/` in your team repository. ShopLink has six:

| File | What it creates | From |
|---|---|---|
| [`main.tf`](deploy-example/infra/main.tf) | Settings, the tag `Project` on everything, the outputs | Lab 10 |
| [`network.tf`](deploy-example/infra/network.tf) | VPC, two public and two private subnets, internet gateway, one NAT gateway, routes | Lab 4 |
| [`data.tf`](deploy-example/infra/data.tf) | DynamoDB table, S3 bucket for uploads | Labs 5 and 6 |
| [`app.tf`](deploy-example/infra/app.tf) | Two security groups, load balancer, launch template, Auto Scaling group | Lab 2 |
| [`user-data.sh`](deploy-example/infra/user-data.sh) | What each server does when it starts: install Docker, fetch the image, run it | Labs 2 and 9 |
| [`function.tf`](deploy-example/infra/function.tf) | The Lambda function and the S3 event that starts it | Labs 6 and 10 |

Compare the files with your `docs/architecture/architecture.svg`, block by block. In your project, every block in the diagram has a resource in the files, and every resource that matters is in the diagram.

**If your database is Amazon RDS,** put it in private subnets, and open its port only to the security group of the servers. Keep the password in `terraform.tfvars`, which Git ignores, and mark its variable `sensitive = true`. In the Learner Lab use `db.t4g.small` with 20 GiB of `gp2` (Lab 5). It costs money every hour, and it takes much longer to create than the rest, so plan for that before a demo.

## Step 4: Apply

Create `infra/terraform.tfvars` on your computer (Git ignores it):

```hcl
prefix = "team3"
image  = "123456789012.dkr.ecr.us-east-1.amazonaws.com/team3-app:v1"
```

```bash
cd infra
terraform init
terraform plan      # read it: how many to add, and is anything destroyed?
terraform apply
```

At the end Terraform prints `app_url`. Wait a few minutes before you open it: each server still has to install Docker and fetch the image.

## Step 5: Check it from the outside in

Do not stop at "the page opens". Check in this order, and keep a screenshot of each for your report.

| # | Check | Good |
|---|---|---|
| 1 | **EC2 → Target Groups →** `team<N>-tg` **→ Targets** | Two targets, *Healthy*, in two zones |
| 2 | `curl -i <app_url>/health` | `200` |
| 3 | Open `app_url` in a browser and use your first user story | It works, and the data is in the database console |
| 4 | Reload several times | Both servers answer (ShopLink prints the server's name) |
| 5 | `aws s3 cp test.jpg s3://<uploads_bucket>/incoming/` | One new line in CloudWatch Logs, `/aws/lambda/team<N>-check-photo` |
| 6 | Terminate one server in the console and keep reloading | The site stays up; a new server is *Healthy* some minutes later |
| 7 | `terraform plan` | *No changes*: the files and AWS agree |

## Step 6: Release a new version

```bash
docker build --platform linux/amd64 -t $REGISTRY/$TEAM-app:v2 app/
docker push $REGISTRY/$TEAM-app:v2
```

Change the tag in `terraform.tfvars` to `v2`, then run `terraform apply`. The Auto Scaling group replaces its servers one after the other, so one always answers. Something wrong? Put `v1` back and apply again.

A pipeline that does this on every push (Lab 11) is a stretch goal.

## Step 7: Take it down, every session

```bash
terraform destroy
```

In the Learner Lab you have 50 USD for the whole course. The NAT gateway, the load balancer and their public addresses alone cost about 14 USD a week, before any server, and they keep costing when your session has ended. Destroy when you stop. `terraform apply` brings everything back.

- `destroy` also deletes the **data**: the table, and the files in the bucket. Keep a small script or file with demo data in the repository and load it after each apply.
- The app's **address changes** with every apply. Never print the old one on a poster.
- Check afterwards: **Resource Groups & Tag Editor → Tag Editor**, tag `Project` = `team<N>`. Only the ECR repository may be left, and it has the tag only if you gave it one.

## When it does not work

Start at the browser and follow the request inwards. The first check that fails is the place to look.

| You see | Likely cause | Look here |
|---|---|---|
| `ExpiredToken` or `InvalidClientTokenId` in the terminal | The session is over, or old credentials | Copy new ones from **AWS Details** |
| `AccessDenied` on `iam:CreateRole` | A role of your own in the Terraform files | Use `LabRole` and `LabInstanceProfile` |
| The address does not answer at all | Security group of the load balancer, or `https://` instead of `http://` | Inbound rules of `team<N>-alb-sg` |
| `503 Service Temporarily Unavailable` | The target group has no servers | **Auto Scaling group → Activity** |
| `502 Bad Gateway` | A server is there, but the app does not answer on its port | Container log, see below |
| Targets are *Unhealthy* | Wrong port or health path, or the app has crashed | **Target group → Health status details**, then the container log |
| Servers come and go, again and again | The app needs longer to start than the grace period, or it never becomes healthy | `health_check_grace_period`, then the container log |
| The page opens, but the data does not load | Table name, or the servers' role | Container log |
| The function does not run | Prefix of the trigger, or the event type | **Lambda → Configuration → Triggers** |
| `BucketNotEmpty` or a dependency error during `destroy` | Something was added by hand | Delete it by hand, then destroy again |

**Read the log of a server.** The servers are in private subnets, so you cannot reach them from outside. Open **EC2 → Instances**, select one, then **Connect → Session Manager**:

```bash
sudo tail -n 40 /var/log/cloud-init-output.log   # did the start script finish?
sudo docker ps -a                                # is the container running?
sudo docker logs app --tail 40                   # what does the app say?
```

## What goes into your repository

```text
app/                         ← code and Dockerfile
infra/                       ← Terraform files, with .terraform.lock.hcl
lambda/<function name>/      ← lambda_function.py
docs/deployment-guide.md     ← how another team builds YOUR system (template below)
```

Write `docs/deployment-guide.md` while you deploy, not afterwards. Start from the **[deployment guide template](deployment-guide-template.md)**. In report 3, a member who did not write it follows it in their own Learner Lab. Whatever they have to ask is missing from the guide.
