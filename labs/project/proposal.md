# Task 1: Project proposal and architecture design

Write a two- to three-page proposal for your capstone app. Explain the problem, the users, the features you can demonstrate and your stretch goals. Trace one user action through the architecture. Justify each AWS service, estimate the monthly cost and identify who owns each part. Finish with the main risks and your plan for the next milestone.

## Start here

**Section 3 requires both a read-only Archboard URL and an embedded SVG of the same design.** The link lets reviewers explore the diagram. The SVG keeps an editable copy with your submitted commit.

1. The leader registers the team’s GitHub repository in **Team → Workspace**. Check the deadline in **Team → Milestones**.
2. Create a branch called `proposal` from the latest default branch. Download the **[proposal template](proposal-template.md)** and save it as `docs/proposal/proposal.md`. Replace the prompts with your team’s answers. Keep the two image lines.
3. [Open Archboard, the system design editor](https://archboard.rathpisey.site/app/). Draw your app, export the SVG and create the share link using A3–A4 below.
4. Add the pricing screenshot. Commit all three files, push the branch and open a pull request. Ask another member to review it, then merge it into the default branch.
5. In **Team → Milestones → Task 1**, choose **Check the repository**. Once both files show **Ready**, the leader chooses **Send**. The site records the latest commit. A push alone does not submit your work.

Use these exact names and letter case, starting at the root of your team repository.

```text
docs/
├── architecture/
│   └── architecture.svg           ← editable Archboard export
└── proposal/
    ├── proposal.md                ← completed template
    └── images/
        └── 01-cost-estimate.png   ← AWS Pricing Calculator screenshot
```

## A1. How Archboard connects to your report

Archboard puts the picture and its editable blocks, zones and connections in one SVG file. GitHub displays the picture. The course website reads the same SVG and lets your team explore it. You can work without signing in. Keep the exported file in Git so everyone can reopen the same version.

## A2. Worked example — ShopLink

ShopLink is the small marketplace from the Lambda plan. Its team drew this diagram in the editor and saved it as `docs/architecture/architecture.svg`. To inspect the example, [download the ShopLink SVG](figures/shoplink-architecture.svg), then choose **File → Open a file (JSON or SVG)…** in Archboard. Use your own design for the submission.

![ShopLink's architecture, drawn in the Archboard editor](figures/shoplink-architecture.svg)

What the diagram makes clear at a glance:

- **Where each part runs.** The load balancer and the API servers are inside the VPC. The servers sit in private subnets, one in each Availability Zone. S3, DynamoDB and Lambda are regional services outside the VPC.
- **Two Availability Zones.** If `us-east-1a` fails, `shop-api-b` still answers through the load balancer.
- **Every block has a name from the naming rules** (`shop-` here, `team<N>-` for you) and **a real AWS service**: the small label under each name (EC2, DynamoDB, Lambda) comes from the block's Technology setting.
- **Labelled connections.** Each arrow points the way the request or event goes, and its label says what travels on it: pages, the API, items, photos. The S3 event to Lambda is an **Async** connection, not a request.

## A3. Draw your architecture

1. Open [Archboard](https://archboard.rathpisey.site/app/). Export any work you want to keep first. Then choose **File → Blank** (under "New from template") for an empty canvas, or start from **3-tier web app** and change it.
2. Type your app's name in the title box at the top.
3. **Zones first.** From **Zones** in the list on the left, add a **Network** (your VPC), two **Failure zones** (your two Availability Zones) inside it, then a **Public subnet** and a **Private subnet** inside each Availability Zone. Drag a zone by its name tab; whatever is inside moves with it.
4. **Blocks.** Type a service in **Search technologies** (for example `EC2`, `DynamoDB` or `Lambda`) and drag it onto the canvas, into the zone where it runs. Select a block to rename it. Its **Technology** setting shows which AWS service it is.
5. **Connections.** Select a block, press **Connect to…**, then click the block the request or event goes to. Click the connection to give it a **Label** and to choose **Request**, **Async** (an event or a queue) or **Data**.
6. Press **Notes** to write two or three sentences about the design. They are saved in the diagram.
7. Use **Flat** to check the layout from above, and **3D** for the picture. **Auto-layout** tidies the blocks; **Ctrl+Z** undoes anything.

Your diagram must show at least:

| Part | What to draw |
|---|---|
| Users | Who uses the app (a Users block) and where their requests enter |
| Network | Your VPC, two Availability Zones, public and private subnets |
| Compute | The load balancer, and the instances in two Availability Zones |
| Data | Your database, and the S3 bucket(s) for files or the website |
| Events | At least one Lambda function and the event that starts it (from your Lambda plan) |
| Names | Every block named by the naming rules: `team<N>-<purpose>` |

## A4. Add the editable SVG and the interactive link

1. In the editor, choose **File → Export SVG picture**. Your browser downloads a `.svg` file named after the diagram.
2. Rename it `architecture.svg` and put it in `docs/architecture/` in your team repository.
3. Choose **File → Open a file (JSON or SVG)…** and select the saved SVG. Click a block and check its name and technology. If you see an error, export it again from the original diagram. Converting a screenshot to SVG loses the editable data.
4. With that SVG open, check the labels and notes. Anyone with the link can read them. Choose **Share → Create read-only link → Copy link**. The URL starts with `https://archboard.rathpisey.site/share/`. The editor address ending in `/app/` opens your browser’s workspace.
5. In section 3 of `docs/proposal/proposal.md`, replace only `YOUR_ARCHBOARD_SHARE_URL` with the full URL. Keep the image line exactly as shown. The `..` takes the image path up one folder to `docs/`.

   ```markdown
   [Explore the architecture in Archboard](YOUR_ARCHBOARD_SHARE_URL)

   ![Architecture diagram](../architecture/architecture.svg)
   ```

   In the `README.md` at the root of the repository, the same picture is:

   ```markdown
   ![Architecture diagram](docs/architecture/architecture.svg)
   ```

6. Open the report on GitHub. Check both images and open the interactive link in a private window. You should see your app’s title and be able to zoom and rotate without signing in. After merging, choose **Team → Workspace → Collect now**, open the report and try **Explore the diagram**.

Keep the link active until grading is complete. To revoke a guest link later, open **Share** in the same browser profile that created it and choose **Revoke link**. Clearing that profile’s cookies removes access to the guest controls.

Use **Export SVG picture**, not **Export PNG picture**: a PNG is only a picture and cannot be opened in the editor again. The course website's check marks a PNG or a hand-drawn SVG as **Fix**.

## A5. Change the diagram later

1. Pull the latest commit.
2. In the editor, choose **File → Open a file (JSON or SVG)…** and pick `docs/architecture/architecture.svg`.
3. Change it, then **File → Export SVG picture** again and replace the file with the same name.
4. Each link preserves one version. Repeat A4 to create a link for the updated SVG and replace the URL in section 3. Commit both changes together, push and open a pull request.

**One member edits the SVG at a time.** Start from the latest merged version to avoid overwriting another member’s changes.

## A6. Before the leader sends

On the course website, open **Team → Milestones → Task 1** and press **Check the repository**. Any member can do this, as often as needed. It collects the repository and checks, at its latest commit:

| File | Ready when |
|---|---|
| `docs/proposal/proposal.md` | The read-only URL works and matches the SVG, the report embeds that SVG, and every image is in the repository |
| `docs/architecture/architecture.svg` | It was exported by the editor (it carries the diagram) and has blocks in it |

Names must match exactly, letter case too (`Proposal.md` is not `proposal.md`). Fix what the check marks **Fix** or **Check**, push, and check again. When everything is **Ready**, the leader presses **Send**. The check is repeated at the commit the send pins and kept with the send. Open the submitted version and check its commit and report. If you submitted an earlier file upload, check the new repository version and send it before the deadline. Earlier versions stay on record.

## A7. Naming rules

Use these names everywhere: in the diagram, in the console and in Git. `<N>` is your team number on the course website (Team 3 → `team3`).

| What | Rule | Example |
|---|---|---|
| Block in the diagram | the resource's name in AWS: `team<N>-<purpose>` | `team3-alb`, `team3-items`, `team3-check-photo` |
| VPC, subnets | `team<N>-vpc`, `team<N>-<public or app>-<a or b>` | `team3-public-a`, `team3-app-b` |
| The diagram | `docs/architecture/architecture.svg` | |
| The report | `docs/proposal/proposal.md`, its pictures in `docs/proposal/images/` | `docs/proposal/images/01-cost-estimate.png` |
| Git branch | `proposal` | |
