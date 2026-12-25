# ITC-I5GIC-CC — Introduction to Cloud Computing

**Institute of Technology of Cambodia** · Department of Information and Communication Engineering (GIC)

Course materials for **GICI5CC — Introduction to Cloud Computing**, academic year 2025–2026.
**Instructor:** Heng Rathpisey

## 📂 Repository Structure

```
ITC-I5GIC-CC/
├── README.md                  # ← You are here
├── slides/                    # Weekly lecture slides (PDF)
└── labs/
    ├── SETUP.md               # AWS Academy Learner Lab, GitHub repository, how to submit
    ├── INDEX.md               # Complete lab index
    ├── REPORT-TEMPLATE.md     # Shared lab report template
    ├── lab1/                  # Lab 1 — Amazon EC2
    │   ├── lab1-instruction.md
    │   ├── README.md          #   Report template
    │   └── figures/           #   Architecture diagrams
    ├── lab2/ … lab11/         # Same layout
    └── lab10/files/           # CloudFormation templates and Terraform starter files
```

## 🖥️ Lecture slides

The weekly lecture slides as PDF. Week 8 has no lecture, but includes **Lab 6 — S3 Events and AWS Lambda**.

| Week | Topic | Slides |
|:---:|-------|:----:|
| 1 | Introduction to cloud computing | [Week-01.pdf](slides/Week-01.pdf) |
| 2 | Deployment and service models | [Week-02.pdf](slides/Week-02.pdf) |
| 3 | Cloud infrastructure, virtualization and EC2 | [Week-03.pdf](slides/Week-03.pdf) |
| 4 | Cloud scaling and load balancing | [Week-04.pdf](slides/Week-04.pdf) |
| 5 | Cloud storage | [Week-05.pdf](slides/Week-05.pdf) |
| 6 | Networking and Amazon VPC | [Week-06.pdf](slides/Week-06.pdf) |
| 7 | Databases — **Lab 5: AWS Databases** | [Week-07.pdf](slides/Week-07.pdf) |
| 8 | No lecture — **Lab 6: S3 Events and AWS Lambda** | — |
| 9 | Serverless and microservices — **Lab 7: API Gateway and DynamoDB** | [Week-09.pdf](slides/Week-09.pdf) |
| 9 | Kubernetes and the game *Race day* (interactive on the course site: **Course → Week 9 → Teaching mode**) | [Kubernetes.pdf](slides/Kubernetes.pdf) |
| 10 | Security and AWS IAM | [Week-10.pdf](slides/Week-10.pdf) |
| 11 | Cost management | [Week-11.pdf](slides/Week-11.pdf) |
| 12 | DevOps and Infrastructure as Code | [Week-12.pdf](slides/Week-12.pdf) |
| 13 | AI/ML services in the cloud | [Week-13.pdf](slides/Week-13.pdf) |
| 14 | Starting your cloud journey | [Week-14.pdf](slides/Week-14.pdf) |
| — | Capstone project brief | [Capstone-Project.pdf](slides/Capstone-Project.pdf) |
| — | Capstone: from design to demo (interactive on the course site: **Course → Capstone Project → Teaching mode**) | [Capstone-Lesson.pdf](slides/Capstone-Lesson.pdf) |

## 🏗️ Capstone project

The deadlines are on the course site, in **Team → Milestones**.

| Milestone | Guide |
|---|---|
| Task 1: Proposal and architecture design | [Proposal](labs/project/proposal.md) |
| Progress report 1: the core works | [Report 1](labs/project/progress-report-1.md) |
| Progress report 2: the app is deployed | [Report 2](labs/project/progress-report-2.md) · [Deploy your app](labs/project/deploy.md) · [Example files](labs/project/deploy-example) |
| Progress report 3: rebuilt, tested and frozen | [Report 3](labs/project/progress-report-3.md) · [Deployment guide template](labs/project/deployment-guide-template.md) |
| Final submission and demo video | [Final submission](labs/project/final-submission.md) · [Record your video](labs/project/video.md) |

## 📅 Weekly lab index

The **lab number** and **teaching week** are different: Lab 5 is taught in Week 7, Lab 6 in Week 8, and Lab 7 in Week 9. Week 8 is a lab-only week (no lecture). Keep lecture slide numbers unchanged.

| Teaching week | Lab | Topic | Lab instructions |
|:---:|:---:|---|---|
| 3 | 1 | Amazon EC2 | [Lab 1](labs/lab1/lab1-instruction.md) |
| 4 | 2 | Load Balancing and Auto Scaling | [Lab 2](labs/lab2/lab2-instruction.md) |
| 5 | 3 | AWS Storage Options and S3 Challenge | [Lab 3](labs/lab3/lab3-instruction.md) · [Challenge](labs/lab3/lab3-challenge.md) |
| 6 | 4 | Amazon VPC | [Lab 4](labs/lab4/lab4-instruction.md) |
| **7** | **5** | **AWS Databases** | [Lab 5](labs/lab5/lab5-instruction.md) |
| **8** | **6** | **S3 Events and AWS Lambda** | [Lab 6](labs/lab6/lab6-instruction.md) |
| **9** | **7** | **API Gateway and DynamoDB** | [Lab 7](labs/lab7/lab7-instruction.md) |
| 11 | 8 | AWS Cost Estimation | [Lab 8](labs/lab8/lab8-instruction.md) |
| 9 | 9 | Amazon ECS | [Lab 9](labs/lab9/lab9-instruction.md) |
| 12 | 10 | CloudFormation and Terraform | [Lab 10](labs/lab10/lab10-instruction.md) |
| 12 | 11 | CI/CD with CodePipeline | [Lab 11](labs/lab11/lab11-instruction.md) |

## 🔬 Labs

Every lab is done individually in your own **AWS Academy Learner Lab**. Start with the [student setup](labs/SETUP.md); the [lab index](labs/INDEX.md) lists every lab with its report template.

| Lab | Title | Link |
|:---:|-------|:----:|
| 1 | Amazon EC2: walkthrough and web solution challenge | [Instructions](labs/lab1/lab1-instruction.md) |
| 2 | Application Load Balancer with an EC2 Auto Scaling group | [Instructions](labs/lab2/lab2-instruction.md) |
| 3 | Understanding AWS storage options (S3, EBS, EFS) | [Instructions](labs/lab3/lab3-instruction.md) · [Challenge](labs/lab3/lab3-challenge.md) |
| 4 | Amazon VPC with public and private subnets | [Instructions](labs/lab4/lab4-instruction.md) |
| 5 | Build a social app with AWS databases | [Instructions](labs/lab5/lab5-instruction.md) |
| 6 | Processing Amazon S3 events using AWS Lambda | [Instructions](labs/lab6/lab6-instruction.md) |
| 7 | RESTful microservices with API Gateway and DynamoDB | [Instructions](labs/lab7/lab7-instruction.md) |
| 8 | Getting started with cost estimation | [Instructions](labs/lab8/lab8-instruction.md) |
| 9 | Getting started with Amazon ECS | [Instructions](labs/lab9/lab9-instruction.md) |
| 10 | Provisioning AWS with CloudFormation and Terraform | [Instructions](labs/lab10/lab10-instruction.md) |
| 11 | CI/CD with AWS CodePipeline | [Instructions](labs/lab11/lab11-instruction.md) |
| – | Kubernetes: from your computer to Amazon EKS | [Instructions](labs/kubernetes/kubernetes-instruction.md) |

## 🚀 Getting Started for Students

```bash
# 1. On GitHub, create an EMPTY repository named CC-GIC-<YourStudentID>

# 2. On your computer, create your course folder
$ mkdir -p ~/cc-gic-<YourStudentID>/cc-lab-<YourStudentID>
$ cd ~/cc-gic-<YourStudentID>

# 3. Initialize git and connect to your GitHub repo
$ git init
$ git branch -M main
$ git remote add origin https://github.com/<YourUsername>/CC-GIC-<YourStudentID>.git

# 4. Add the .gitignore from labs/SETUP.md, then start Lab 1
```

### 📂 Your Submission Repo Structure

```
cc-gic-<YourStudentID>/                    # GitHub repository CC-GIC-<YourStudentID>
├── .gitignore
└── cc-lab-<YourStudentID>/                # Lab submissions
    ├── lab1/
    │   ├── README.md                      # Your lab report
    │   └── images/                        # Screenshots, named as the lab lists them
    ├── lab2/
    ├── lab3-challenge/
    └── ...
```

> Each lab lists the exact files it expects. Every console screenshot must show your Learner Lab user name. Never commit keys (`*.pem`), AWS credentials or Terraform state files.

---

<div align="center">

**Introduction to Cloud Computing — ITC 2026**

</div>
