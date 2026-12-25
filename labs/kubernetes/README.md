# Submission — Kubernetes and Amazon EKS

Copy this template to `cc-lab-YOUR_ID/kubernetes/README.md` in your own repository. Follow [the instructions](kubernetes-instruction.md). Put your screenshots in `kubernetes/images/`, your application files in `kubernetes/app/` and your YAML files in `kubernetes/k8s/`.

- **Student name:**
- **Student ID:**
- **Learner Lab user name:**
- **Date completed:**

---

# Part 1 — Kubernetes on my computer

## 1. Local cluster

![Docker Desktop with tickets-web, 3/3 pods](images/01-local-cluster.png)

## 2. Version 1 in the browser

![Campus Tickets v1 with my student ID](images/02-local-v1.png)

## 3. Self-healing

![The deleted pod and its replacement](images/03-self-healing.png)

## 4. Version 2 in the browser

![Campus Tickets v2 with my student ID](images/04-local-v2.png)

# Part 2 — Amazon EKS

## 5. EKS cluster

![tickets-eks, Active](images/05-eks-cluster.png)

## 6. Image in ECR

![ECR repository tickets-web with the image v2](images/06-ecr-image.png)

## 7. Nodes

![Two nodes, Ready](images/07-eks-nodes.png)

## 8. Application on AWS

- **Web address:** `http://…elb.amazonaws.com:8080`
- **Tested by:** (alone, or team number and tests passed, for example 6 of 7)

![The load balancer with the DNS name of my web address](images/08-load-balancer.png)

## 9. High availability

![The pods before and after the node was drained](images/09-node-drain.png)

## Files

- [app/default.conf.template](app/default.conf.template)
- [app/Dockerfile](app/Dockerfile)
- [k8s/deployment.yaml](k8s/deployment.yaml)
- [k8s/service.yaml](k8s/service.yaml)

---

## Questions

1. You deleted a pod and a new one appeared. Which Kubernetes object made that happen, and how did it know that a pod was missing?
2. You scaled to five pods, but after you applied version 2 there were three. Why? What should you change to keep five?
3. The site kept answering during the update to version 2. Explain the part of the `readinessProbe` in this.
4. `service.yaml` is the same file in both parts. What did it create on your computer, and what did it create on AWS?
5. Compare EKS with the ECS service on Fargate from Lab 9. Name one thing you had to manage in this lab that Fargate managed for you, and one advantage of using Kubernetes.

## Problems and how I solved them (optional)

## AI note (optional)

One suggestion an AI tool gave you and how you checked it.

## Clean up

- [ ] Application deleted with `kubectl delete -f k8s/`, and the load balancer is gone.
- [ ] Node group `tickets-nodes` deleted, then cluster `tickets-eks` deleted.
- [ ] ECR repository `tickets-web` deleted.
- [ ] No EC2 instance is running.
- [ ] Local application deleted and the Docker Desktop cluster stopped.
