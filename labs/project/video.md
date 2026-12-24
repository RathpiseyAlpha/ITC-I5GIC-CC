# Record your demo video

The video shows your system working from beginning to end. Your Learner Lab session ends and your address changes, so the video is the lasting proof that it ran. It is also your safety net if the lab or the network fails during the live demo.

| What | Rule |
|---|---|
| Length | 5 to 8 minutes |
| Quality | 1080p, text on the screen readable, one clear voice at a time |
| Who | Every member speaks, and says their name first |
| Where | An unlisted YouTube video, or a file in Google Drive that anyone with the link can view |
| What you hand in | The **link**, in `docs/demo/video.md`. Never commit the video itself |
| Deadline | The same as the **final submission** in **Team → Milestones** |

## The parts

| Time | Show | Say |
|---|---|---|
| 0:00 to 0:30 | The app's first page | The problem, who has it, and what the app does. Team and names. |
| 0:30 to 1:30 | The architecture diagram | One request through the diagram, block by block. |
| 1:30 to 4:00 | The app at its **public address** | The minimum user stories, live. Create something, find it again, change it. |
| 4:00 to 5:00 | The AWS console | The new record in the database. Two healthy targets. The event, and the log line of the function. |
| 5:00 to 6:00 | Terminate one server, reload the app | What the load balancer and the Auto Scaling group do. Cut the waiting time, and say that you cut it. |
| 6:00 to 7:00 | The repository, and `terraform plan` with *No changes* | Where the infrastructure is described, and how to rebuild it. |
| 7:00 to 7:30 | One slide or the diagram | What it costs, one decision with its trade-off, and what you would improve. |

Shorter is fine if nothing is missing. The app takes the most time, not the slides.

## Before you record

1. **Deploy fresh** and load the demo data. Check the app once from a phone, outside the campus network.
2. **Write one line for each part**, not a full text. Reading aloud sounds like reading aloud.
3. **Clean the screen.** Close mail and chat, turn off notifications, hide the bookmarks bar. Zoom the browser to 125 % and make the terminal font large.
4. **Hide secrets.** AWS Details, access keys, passwords, `terraform.tfvars` and `~/.aws/credentials` must never be visible. Your account number and the Learner Lab user name may be.
5. **Record ten seconds and listen.** Bad sound ruins more videos than a bad picture. Use a headset in a quiet room.

## Record

Any recorder will do:

- **OBS Studio** (Windows, macOS, Linux): record the screen and the microphone, 1920 × 1080, 30 frames a second.
- **Zoom, Google Meet or Teams:** share the screen and record the meeting. Easiest when the team is not in one room.
- **Windows:** the Snipping Tool also records the screen, with sound.

Record **part by part** and join the parts. A mistake then costs one minute, not eight. Do not speed up or edit what the app does. Cutting a wait is fine when you say so.

## Upload, and test the link

1. **YouTube:** visibility **Unlisted**, not Private. **Google Drive:** Share → General access → **Anyone with the link**, Viewer.
2. Open the link in a **private window**, where you are not signed in. If it asks you to sign in, your instructor cannot see it either.
3. Watch it once from beginning to end. Can you read the text? Do you hear every speaker? Is a secret visible? If so, delete the video, record again, and make the secret useless.
4. Create `docs/demo/video.md`:

   ```markdown
   # Demo video

   - **Link:** https://
   - **Length:**
   - **Recorded on:**
   - **Commit shown:**

   | Time | Part | Speaker |
   |---|---|---|
   | 0:00 | The problem and the app | |
   | 0:30 | Architecture | |
   | 1:30 | User stories | |
   | 4:00 | In the AWS console | |
   | 5:00 | One server lost | |
   | 6:00 | Repository and Terraform | |
   | 7:00 | Cost, trade-off, improvements | |
   ```

Keep the video online, with the same link, until your grades are final.
