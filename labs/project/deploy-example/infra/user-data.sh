#!/bin/bash
# Runs once, when a server starts: install Docker, sign in to ECR with the server's role, start the app.
set -euxo pipefail
dnf install -y docker
systemctl enable --now docker
aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin ${registry}
docker run -d --name app --restart always -p 5000:5000 -e AWS_REGION=us-east-1 -e TABLE=${table} ${image}
