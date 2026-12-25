# Kubernetes: from Your Computer to Amazon EKS

| Item | Details |
|---|---|
| Work | Part 1 alone, on your own computer. Part 2 in an AWS Academy Learner Lab, alone or as a team with one Learner Lab |
| Region | US East (N. Virginia) `us-east-1` |
| Technologies | Docker Desktop, Kubernetes, `kubectl`, Amazon EKS, Amazon ECR, Elastic Load Balancing, AWS CloudShell |
| Submit | `cc-lab-YOUR_ID/kubernetes/` in your GitHub repository `CC-GIC-YOUR_ID`: `README.md`, 2 app files, 2 YAML files and 9 screenshots |

**Kubernetes** runs containers on a group of machines called a **cluster**. You write down the state you want, for example “three copies of this container”, and Kubernetes keeps the cluster in that state. **Amazon Elastic Kubernetes Service (EKS)** is Kubernetes managed by AWS: AWS runs the control plane, and you run your containers on EC2 nodes.

In this Cloud Lab, you’ll first run a small web application on a Kubernetes cluster on your own computer, where mistakes cost nothing. Then you’ll run the same application on **Amazon EKS**, with the same files.

The following is the high-level architecture diagram of what you will build:

![High-level architecture: the same application on a local cluster and on Amazon EKS](figures/architecture.svg)

## Scenario

Your team runs **Campus Tickets**, a page that sells tickets for student events. Today it is one container on one computer. When the container stops, the site is down until someone notices. When a popular event opens, one container is too slow. Each update takes the site offline.

Your task is to fix these three problems with Kubernetes, test the solution on your computer, and then move it to AWS.

## Lab Objectives

After this lab, you can:

1. Start a local Kubernetes cluster and deploy an application with a **Deployment** and a **Service**.
2. Show that Kubernetes replaces a failed pod, and scale the application.
3. Release a new version without stopping the site, and roll it back.
4. Create an **Amazon EKS** cluster with a managed node group, and push an image to **Amazon ECR**.
5. Deploy the same YAML files on EKS behind an AWS load balancer, and explain what changed.

## Screenshots in this lab

| File | Task | What it shows |
|---|---|---|
| `01-local-cluster.png` | 3 | Docker Desktop, **Kubernetes** view: deployment `tickets-web` with 3/3 pods |
| `02-local-v1.png` | 3 | Browser at `localhost:8080`: *Campus Tickets v1* with your student ID |
| `03-self-healing.png` | 4 | Terminal: the deleted pod and the new pod that replaced it |
| `04-local-v2.png` | 5 | Browser at `localhost:8080`: *Campus Tickets v2* with your student ID |
| `05-eks-cluster.png` | 6 | EKS cluster `tickets-eks` with status *Active* |
| `06-ecr-image.png` | 7 | ECR repository `tickets-web` with the image `v2` |
| `07-eks-nodes.png` | 8 | Cluster `tickets-eks`, **Compute** tab: 2 nodes *Ready* |
| `08-load-balancer.png` | 9 | EC2 → Load Balancers: the load balancer with its **DNS name**, the same name as in your web address |
| `09-node-drain.png` | 10 | CloudShell: the pods before and after you drain one node |

Every AWS console screenshot must show your Learner Lab user name at the top-right. The local screenshots have no user name, so your **student ID on the page** is the proof that the work is yours.

## Getting Started

Five Kubernetes words are enough for this lab:

| Word | Meaning | Closest idea in the earlier labs |
|---|---|---|
| **Node** | A machine that runs containers | An EC2 instance |
| **Pod** | One running copy of your container. The smallest unit | An ECS task |
| **Deployment** | Keeps a number of identical pods running and updates them | An ECS service, an Auto Scaling group |
| **Service** | One stable address that spreads traffic over the pods | A load balancer with its target group |
| **`kubectl`** | The command that talks to the cluster | The AWS CLI |

### General guidelines

- Install [Docker Desktop](https://docs.docker.com/desktop/) and start it. It includes `kubectl`.
- Write all commands in **Bash** (Git Bash on Windows, Terminal on macOS and Linux).
- Replace `YOUR_ID` with your student ID and `YOUR_USERNAME` with your GitHub user name.
- Use the resource names given in the lab.
- Finish Part 2 in **one Learner Lab session**. The EKS cluster, its two nodes and the load balancer cost money for every hour they exist, also when you close the browser. See [Cost and session time](#cost-and-session-time).

---

# Part 1 — Kubernetes on Your Computer

## Task 1: Start a Local Cluster

Docker Desktop can run a complete Kubernetes cluster with one node.

- Open Docker Desktop and click “Kubernetes” in the left menu.
- Click the “Create cluster” button.

  ![The Kubernetes view in Docker Desktop before a cluster exists](figures/docker-enable-kubernetes.png)

- Select “Kubeadm” as the cluster type and click the “Create” button. Your version number may be different.

  ![Create Kubernetes Cluster with Kubeadm selected](figures/docker-create-cluster.png)

- Click the “Install” button. Docker Desktop downloads the Kubernetes images, so you need an internet connection.
- Wait until the bottom of the window shows “Kubernetes running”.

Check the cluster from your terminal:

```bash
kubectl config use-context docker-desktop
kubectl get nodes
```

```text
NAME             STATUS   ROLES           AGE   VERSION
docker-desktop   Ready    control-plane   7s    v1.36.1
```

## Task 2: Build the Application Image

The application is one small web page served by **NGINX**. It shows which pod and which node answered. You create four short files in this lab. If you need to compare yours, the originals are [Dockerfile](files/app/Dockerfile), [default.conf.template](files/app/default.conf.template), [deployment.yaml](files/k8s/deployment.yaml) and [service.yaml](files/k8s/service.yaml).

- Create the lab folders:

  ```bash
  mkdir -p ~/cc-gic-YOUR_ID/cc-lab-YOUR_ID/kubernetes/{app,k8s,images}
  cd ~/cc-gic-YOUR_ID/cc-lab-YOUR_ID/kubernetes
  ```

- Create the file `app/default.conf.template`:

  ```nginx
  server {
      listen 80;

      location / {
          default_type text/html;
          return 200 '<body style="font-family:sans-serif;margin:0;font-size:20px;line-height:1.8">
  <h1 style="background:#1d4ed8;color:white;margin:0;padding:20px">Campus Tickets v1</h1>
  <p style="padding:0 20px"><b>Student ID:</b> ${STUDENT_ID}<br><b>Pod:</b> ${POD_NAME}<br><b>Node:</b> ${NODE_NAME}</p>
  </body>';
      }

      location /whoami {
          default_type text/plain;
          return 200 "v1 | ${STUDENT_ID} | ${POD_NAME} | ${NODE_NAME} | ${TEAM_CODE}\n";
      }
  }
  ```

  When the container starts, NGINX replaces names such as `${STUDENT_ID}` and `${POD_NAME}` with the values Kubernetes gives it. The address `/whoami` returns the same facts in one line, for tests in the terminal.

- Create the file `app/Dockerfile` (capital *D*, no extension):

  ```dockerfile
  FROM nginx:1.30-alpine-slim
  COPY default.conf.template /etc/nginx/templates/
  ```

- Build the image and check its size:

  ```bash
  docker build -t tickets-web:v1 app
  docker images tickets-web
  ```

The image is small, about **20 MB**, because it starts from the `alpine-slim` version of NGINX. Your Docker version may count the size differently. A small image is faster to push, to pull and to start.

> **Note:** Always give the image a version, such as `v1`. With the tag `latest`, Kubernetes tries to download the image from the internet and does not find it.

## Task 3: Deploy the Application

You describe what you want in YAML files, and `kubectl apply` sends them to the cluster.

- Create the file `k8s/deployment.yaml`. Replace `YOUR_ID` with your student ID and keep the quotation marks:

  ```yaml
  apiVersion: apps/v1
  kind: Deployment
  metadata:
    name: tickets-web
  spec:
    replicas: 3
    selector:
      matchLabels: {app: tickets-web}
    template:
      metadata:
        labels: {app: tickets-web}
      spec:
        containers:
          - name: tickets-web
            image: tickets-web:v1
            ports:
              - containerPort: 80
            env:
              - name: STUDENT_ID
                value: "YOUR_ID"
              - name: POD_NAME
                valueFrom: {fieldRef: {fieldPath: metadata.name}}
              - name: NODE_NAME
                valueFrom: {fieldRef: {fieldPath: spec.nodeName}}
              - name: TEAM_CODE
                value: "none"
            readinessProbe:
              httpGet: {path: /whoami, port: 80}
            lifecycle:
              preStop: {sleep: {seconds: 3}}
  ```

  | Line | What it does |
  |---|---|
  | `replicas: 3` | Keeps three pods running |
  | `matchLabels` and `labels` | The Deployment and the Service find their pods by the label `app: tickets-web` |
  | `env` | Gives your student ID, the pod name and the node name to the container. `TEAM_CODE` is for the team activity in Part 2: keep it, the container does not start without it |
  | `readinessProbe` | A pod receives traffic only after `/whoami` answers |
  | `preStop` | A pod waits 3 seconds before it stops, so requests already on their way still get an answer |

- Create the file `k8s/service.yaml`:

  ```yaml
  apiVersion: v1
  kind: Service
  metadata:
    name: tickets-web
  spec:
    type: LoadBalancer
    selector:
      app: tickets-web
    ports:
      - port: 8080
        targetPort: 80
  ```

- Send both files to the cluster and look at the result:

  ```bash
  kubectl apply -f k8s/
  kubectl rollout status deployment/tickets-web
  kubectl get pods,services
  ```

  ```text
  NAME                               READY   STATUS    RESTARTS   AGE
  pod/tickets-web-86d8bd8484-927t6   1/1     Running   0          1s
  pod/tickets-web-86d8bd8484-drc2g   1/1     Running   0          1s
  pod/tickets-web-86d8bd8484-dslms   1/1     Running   0          1s

  NAME                  TYPE           CLUSTER-IP       EXTERNAL-IP   PORT(S)          AGE
  service/kubernetes    ClusterIP      10.96.0.1        <none>        443/TCP          15m
  service/tickets-web   LoadBalancer   10.110.231.195   localhost     8080:31237/TCP   1s
  ```

- Open the “Kubernetes” view in Docker Desktop. It shows the same deployment, pods, node and services. If it still shows old pods, click another page in the left menu and come back.

  ![The Kubernetes view with the tickets-web deployment and its three pods](figures/docker-kubernetes-view.png)

- Open <http://localhost:8080> in your browser.

  ![Campus Tickets v1 in the browser](figures/browser-v1.png)

- Send ten requests and read the pod names:

  ```bash
  for i in $(seq 1 10); do curl -s http://localhost:8080/whoami; done
  ```

  Different pods answer. The Service spreads the requests over them.

> 📸 **Screenshots:**
> - `01-local-cluster.png`: the “Kubernetes” view in Docker Desktop with `tickets-web`, *3/3* pods.
> - `02-local-v1.png`: the browser with the address bar, *Campus Tickets v1* and your student ID.

## Task 4: Self-Healing and Scaling

### Delete a pod

A pod can fail at any time. Delete one yourself and see what Kubernetes does:

- Copy one pod name from `kubectl get pods`, then run the commands with that name:

  ```bash
  kubectl delete pod POD_NAME
  kubectl get pods
  ```

  ```text
  pod "tickets-web-86d8bd8484-927t6" deleted from default namespace
  NAME                           READY   STATUS    RESTARTS   AGE
  tickets-web-86d8bd8484-drc2g   1/1     Running   0          29s
  tickets-web-86d8bd8484-dslms   1/1     Running   0          29s
  tickets-web-86d8bd8484-ttfkf   1/1     Running   0          4s
  ```

A new pod with a new name is already there. You asked for three pods, so Kubernetes created another one.

> 📸 **Screenshot `03-self-healing.png`:** the terminal with the `kubectl delete pod` command and the pod list after it, with the new pod.

### Scale the application

A popular event opens. Run five pods instead of three:

```bash
kubectl scale deployment tickets-web --replicas=5
kubectl get pods
```

You now see five pods. Leave it at five and continue: you’ll see in the next task what happens to this number.

## Task 5: Update and Roll Back

### Release version 2

- Make three changes in `app/default.conf.template`:

  | Find | Change to |
  |---|---|
  | `Campus Tickets v1` | `Campus Tickets v2` |
  | `#1d4ed8` (blue) | `#15803d` (green) |
  | `return 200 "v1` | `return 200 "v2` |

- Build the new version:

  ```bash
  docker build -t tickets-web:v2 app
  ```

- In `k8s/deployment.yaml`, change `image: tickets-web:v1` to `image: tickets-web:v2`.
- Apply the files and follow the update:

  ```bash
  kubectl apply -f k8s/
  kubectl rollout status deployment/tickets-web
  kubectl get pods
  ```

Kubernetes starts a new pod, waits until it is ready, removes an old one, and repeats. The site keeps answering during the whole update.

Look at the number of pods: it is **three** again, not five. The file still says `replicas: 3`, and `kubectl apply` makes the cluster match the file. To keep five pods, change the number in the file.

- Refresh <http://localhost:8080>.

  ![Campus Tickets v2 in the browser](figures/browser-v2.png)

> 📸 **Screenshot `04-local-v2.png`:** the browser with the address bar, *Campus Tickets v2* and your student ID.

### Roll back

Imagine that version 2 has a bug. Go back to the version before it:

```bash
kubectl rollout undo deployment/tickets-web
kubectl rollout status deployment/tickets-web
curl http://localhost:8080/whoami
```

The answer starts with `v1` again. If it still says `v2`, an old pod was closing: run the `curl` command again. `kubectl` also prints a warning, because the cluster no longer matches your file. Apply the file to return to version 2:

```bash
kubectl apply -f k8s/
kubectl rollout status deployment/tickets-web
curl http://localhost:8080/whoami
```

### Save your work

Part 2 uses these files from your GitHub repository, so push them now:

```bash
cd ~/cc-gic-YOUR_ID
git add .
git commit -m "Kubernetes on my computer"
git push
```

---

# Part 2 — The Same Application on Amazon EKS

> **Draft:** Part 2 has not been tested in a Learner Lab yet. Names and buttons in the AWS console may be different, and the console pictures are still to be added.

Start your **Learner Lab**, open the **AWS Management Console** and check that the Region is **US East (N. Virginia)**.

## Cost and session time

These resources cost about **0.23 USD per hour**:

| Resource | USD per hour |
|---|---|
| EKS cluster | 0.10 |
| Two `t3.medium` nodes | 0.08 |
| Load balancer | 0.03 |
| Public IP addresses | 0.02 |

- **Budget:** your account has 50 USD. If you forget to clean up, the cluster and the load balancer alone use more than 20 USD in one week. The amount shown in the Learner Lab can be up to 8 hours old.
- **More time:** the time left is at the top of the Learner Lab page. Click “Start Lab” again before it runs out, and the timer starts again.
- **If the session ends:** the Learner Lab stops your EC2 nodes, so your site goes offline. The EKS cluster and the load balancer stay and keep costing money. Start the lab again, open CloudShell and run `kubectl get nodes` until two nodes are `Ready`. This can take 15 minutes or more, and the nodes can have new names. Then continue, or clean up.
- **If you cannot finish today:** do the [Clean Up](#clean-up) anyway. Your files are in GitHub, so you can create everything again another day.

## As a team: the live tests

Your instructor can open the room **Kubernetes on EKS** in *Game* on the course site. The site then asks your web address for the page all the time and tests it while you work:

| Test | What you do | What the site checks |
|---|---|---|
| 1. Online | Enter your address | The page answers with your team’s code |
| 2. Load spreading | Nothing | Three different pods answer |
| 3. Self-healing | Delete a pod | A new pod takes its place |
| 4. Scaling | Scale to the number you are given | Exactly that number of pods answers |
| 5. Update without downtime | Put a new code in `deployment.yaml` and apply it | The new code is live and no request was missed |
| 6. Node drain | Empty one node | All pods move and the page keeps answering |
| 7. Clean-up | Delete the application | The load balancer is gone |

Finish Tasks 6 to 8 **before** the round starts, because the cluster and the nodes need 15 to 20 minutes. During the round, follow the steps in the room: they replace Task 9, Task 10 and the first step of the clean-up. The room also counts the four console pictures `05` to `08` in your repositories, so push them during the round.

## Task 6: Create the EKS Cluster

The cluster is the **control plane**: the part of Kubernetes that keeps the desired state and decides where pods run. On EKS, AWS runs it for you.

- Search for “EKS” in the console and open **Elastic Kubernetes Service**.
- Click “Add cluster,” and then “Create.”
- Under “Configuration options,” select “Custom configuration.”
- Turn **off** “Use EKS Auto Mode.” In this lab you add the nodes yourself, in Task 8.
- On the “Configure cluster” page:
  - Name: `tickets-eks`
  - Cluster IAM role: select the role with `LabEksClusterRole` in its name. If your list does not have it, select `LabRole`.
  - Kubernetes version: keep the default version, with “Standard support.”
  - Keep the other settings and click “Next.”
- On the “Specify networking” page:
  - VPC: the default VPC
  - Subnets: keep only the subnets in **us-east-1a** and **us-east-1b** and remove the others.
  - Keep the other settings and click “Next.”
- Keep the defaults on the observability and add-on pages, and click “Next” on each.
- On the “Review and create” page, click the “Create” button.

The status is *Creating* for about 10 to 15 minutes. Continue with Task 7 while you wait.

> 📸 **Screenshot `05-eks-cluster.png`:** *EKS → Clusters → tickets-eks* with the status *Active*. Take it when the cluster is ready.

## Task 7: Push the Image to Amazon ECR

On your computer, Kubernetes used the image you built there. The EKS nodes cannot see your computer, so the image must be in a **registry**: Amazon ECR.

You work in **AWS CloudShell**, a terminal in the console with `docker`, `git`, `kubectl` and the AWS CLI. It is already signed in to your account, so you never copy AWS keys.

- Click the CloudShell icon at the top of the console and wait for the prompt.
- Get your files from GitHub. If your repository is private, use your personal access token as the password:

  ```bash
  git clone https://github.com/YOUR_USERNAME/CC-GIC-YOUR_ID.git
  cd CC-GIC-YOUR_ID/cc-lab-YOUR_ID/kubernetes
  ```

- Create the repository, and keep its address in the variable `REPO`:

  ```bash
  aws ecr create-repository --repository-name tickets-web --region us-east-1
  REPO=$(aws ecr describe-repositories --repository-names tickets-web --region us-east-1 --query 'repositories[0].repositoryUri' --output text)
  echo $REPO
  ```

- Log in to ECR, then build and push version 2:

  ```bash
  aws ecr get-login-password --region us-east-1 | docker login --username AWS --password-stdin ${REPO%/*}
  docker build -t $REPO:v2 app
  docker push $REPO:v2
  ```

> **Note:** CloudShell closes after some time without activity. If `echo $REPO` prints an empty line, go back to the `kubernetes` folder and run the `REPO=...` line again.

> 📸 **Screenshot `06-ecr-image.png`:** *Amazon ECR → Repositories → tickets-web* with the image tag `v2`.

## Task 8: Add the Nodes

A cluster without nodes has nowhere to run pods. A **managed node group** creates EC2 instances and joins them to the cluster.

- Wait until `tickets-eks` is *Active*, and open it.
- Open the “Compute” tab and click “Add node group.”
- On the “Configure node group” page:
  - Name: `tickets-nodes`
  - Node IAM role: select the role with `LabEksNodeRole` in its name. If your list does not have it, select `LabRole`.
  - Click “Next.”
- On the “Set compute and scaling configuration” page:
  - Instance types: `t3.medium` only
  - Desired size, minimum size and maximum size: **2**, **2** and **2**
  - Keep the other settings and click “Next.”
- Keep the two subnets, click “Next,” and then “Create.”

Wait a few minutes until the node group is *Active*. Then connect `kubectl` in CloudShell to the cluster:

```bash
aws eks update-kubeconfig --name tickets-eks --region us-east-1
kubectl get nodes
```

You see **two** nodes with the status `Ready`. Their names start with `ip-`: they are EC2 instances in your VPC.

> 📸 **Screenshot `07-eks-nodes.png`:** *EKS → tickets-eks → Compute* with two nodes, *Ready*.

## Task 9: Deploy the Same Files

Only one line is different on AWS: the address of the image.

- In CloudShell, in the `kubernetes` folder, change the image line and check it:

  ```bash
  sed -i "s|image: tickets-web:v2|image: $REPO:v2|" k8s/deployment.yaml
  grep image: k8s/deployment.yaml
  ```

- Deploy with the same command as on your computer:

  ```bash
  kubectl apply -f k8s/
  kubectl rollout status deployment/tickets-web
  kubectl get pods -o wide
  kubectl get service tickets-web
  ```

On your computer, `EXTERNAL-IP` was `localhost`. On EKS, the same `type: LoadBalancer` makes AWS create an **Elastic Load Balancer**, and `EXTERNAL-IP` is its DNS name, ending in `.us-east-1.elb.amazonaws.com`.

- Wait 2 to 3 minutes, then open `http://<EXTERNAL-IP>:8080` in your browser. Use `http`, not `https`.
- Read the **Node** line: the page now runs on an EC2 instance.

- In the console, open **EC2 → Load Balancers** and select the load balancer. Its **DNS name** is the address you just opened.

> 📸 **Screenshot `08-load-balancer.png`:** *EC2 → Load Balancers* with the DNS name of your load balancer. Together with your web address, it shows that the site runs in your account.

## Task 10: Test High Availability

Your computer had one node. If it stops, every pod stops. EKS has two nodes in two Availability Zones, so you can empty one of them, as you would before maintenance:

- List the pods with their nodes, and copy the name of a node that runs at least one `tickets-web` pod:

  ```bash
  kubectl get pods -o wide
  ```

- Drain that node, and list the pods again:

  ```bash
  kubectl drain NODE_NAME --ignore-daemonsets --delete-emptydir-data
  kubectl get pods -o wide
  ```

All three pods now run on the other node. Refresh the browser: the site still answers.

- Allow pods on the node again:

  ```bash
  kubectl uncordon NODE_NAME
  ```

> 📸 **Screenshot `09-node-drain.png`:** CloudShell with the pod list before the drain, the `kubectl drain` command, and the pod list after it.

---

# Clean Up

Take all screenshots **before** you clean up. Follow this order. If you delete the cluster first, the load balancer stays in your account and keeps costing money.

**On AWS:**

1. In CloudShell, delete the application. This also deletes the load balancer:

   ```bash
   kubectl delete -f k8s/
   ```

2. Open **EC2 → Load Balancers** and check that the load balancer is gone.
3. Open **EKS → tickets-eks → Compute**, delete the node group `tickets-nodes`, and wait until it disappears.
4. Delete the cluster `tickets-eks`.
5. Delete the ECR repository:

   ```bash
   aws ecr delete-repository --repository-name tickets-web --region us-east-1 --force
   ```

6. Open **EC2 → Instances** and check that no node is running.

**On your computer:**

```bash
cd ~/cc-gic-YOUR_ID/cc-lab-YOUR_ID/kubernetes
kubectl config use-context docker-desktop
kubectl delete -f k8s/
kubectl wait --for=delete pod -l app=tickets-web --timeout=60s
docker rmi tickets-web:v1 tickets-web:v2
```

Then open the “Kubernetes” view in Docker Desktop and click the “Stop” button, so that the cluster does not use your memory.

# If Something Goes Wrong

| What you see | What to do |
|---|---|
| Pod status `ErrImagePull` or `ImagePullBackOff` | The image name in `deployment.yaml` is not the name you built or pushed. Compare it with `docker images` (Part 1) or with ECR (Part 2). |
| `localhost:8080` does not open, or shows another program | Another program uses port 8080. In `service.yaml`, change `port: 8080` to `port: 8085` and apply again. Wait up to a minute, then open <http://localhost:8085>. |
| `kubectl` shows the wrong cluster | Run `kubectl config get-contexts`. The `*` marks the cluster you are using. |
| `EXTERNAL-IP` stays `<pending>` on EKS | Wait 3 minutes, then read the last lines of `kubectl describe service tickets-web`. |
| The load balancer address does not open | Its DNS name needs a few minutes. Check that you typed `http://` and `:8080`. |

# Submission

1. Save your 9 screenshots in `kubernetes/images/`.
2. Copy the [report template](README.md) to `cc-lab-YOUR_ID/kubernetes/README.md` and fill it in.
3. Check the structure:

   ```text
   cc-lab-YOUR_ID/
   └── kubernetes/
       ├── README.md
       ├── app/
       │   ├── Dockerfile
       │   └── default.conf.template
       ├── k8s/
       │   ├── deployment.yaml
       │   └── service.yaml
       └── images/
           ├── 01-local-cluster.png
           ├── 02-local-v1.png
           ├── 03-self-healing.png
           ├── 04-local-v2.png
           ├── 05-eks-cluster.png
           ├── 06-ecr-image.png
           ├── 07-eks-nodes.png
           ├── 08-load-balancer.png
           └── 09-node-drain.png
   ```

4. Commit and push:

   ```bash
   cd ~/cc-gic-YOUR_ID
   git add .
   git commit -m "Kubernetes and Amazon EKS"
   git push
   ```
