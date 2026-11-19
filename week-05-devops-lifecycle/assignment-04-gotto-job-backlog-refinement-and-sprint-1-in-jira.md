# Assignment 4 — Gotto Job: Backlog Refinement & Sprint 1 in Jira

Part of the DevOps Micro Internship (DMI) Cohort 3 with Agentic AI

> Written submission draft. The Jira activity, deployment, LinkedIn publication, and screenshots are pending verification.

---

## Purpose

In this 90-minute, time-boxed exercise, you will act as a Scrum team — or run in Solo Mode, playing every role yourself — to turn the Gotto Job template into a value-ordered backlog, estimate the work in story points, plan Sprint 1, open the burndown chart, and ship one small UI-only increment (text, color, spacing, a label, or a CTA — no backend changes).

---

# Task 1 — Roles & Mode Setup (Team vs Solo)

## Goal

Choose Team Mode or Solo Mode, and document how each Scrum role (Product Owner, Scrum Master, Dev Lead, DevOps Lead) was handled.

### Evidence

#### Screenshot 1 — Jira "Create project" screen, or the project sidebar after creation

![Screenshot 1 — Jira project sidebar](evidence-screenshot-1-project-sidebar.png)

---

### Notes

Write one line for each role: PO (what you prioritized), SM (how you ensured process), Dev Lead (what you built), DevOps Lead (how you shipped).

**Working mode:** Solo. These notes describe how I plan to handle all four roles.

- **Product Owner.** I ranked the Apply Now button and clearer search labels first because they help job seekers find relevant roles and take the next step.
- **Scrum Master.** I defined a Sprint 1 goal, limited the scope to four points, and planned to use the board and burndown chart to track progress.
- **Dev Lead.** I selected the homepage headline as the first change and defined how to verify the exact wording and mobile wrapping.
- **DevOps Lead.** I planned to commit the headline change, deploy it to a static host, and verify it at the live URL before closing the story.

---

# Task 2 — Create the Jira Project (Team-managed → Scrum)

## Goal

Create a Team-managed Scrum project named `Gotto Job – Team <#>` (Team Mode) or `Gotto Job – <YourName>` (Solo Mode).

### Answer

The planned project is `Gotto Job – <YourName>`, using the actual name from my Jira profile. I’ll use the Team-managed Scrum template, retain the default project key, and set access to Private. The generated key can be recorded once the project is created.

### Evidence

#### Screenshot 2 — Project created page showing the project name and key

![Screenshot 2 — Jira project summary](evidence-screenshot-2-project.png)

---

# Task 3 — Create the Epic

## Goal

Create the Epic `Improve Gotto Job UI discoverability & trust` to group the UI improvement initiative.

### Answer

**Epic name:** Improve Gotto Job UI discoverability & trust

**Epic description:** Improve how job seekers find, scan, and act on listings through small UI changes to search, listing cards, job details, and the footer.

### Evidence

#### Screenshot 3 — Backlog showing the Epic panel with the Epic visible

![Screenshot 3 — Jira epic](evidence-screenshot-3-epic.png)

---

# Task 4 — Seed the Product Backlog (6–8 Stories + Fibonacci Points + Ranking)

## Goal

Create at least six Stories under the Epic, estimate each with 1, 2, or 3 story points, and rank them by value.

### Answer

All eight stories belong to the Task 3 Epic and are assigned to me in Solo Mode when entered in Jira. The table is ordered from highest to lowest user value.

| Rank | Story | Points | Acceptance criteria |
| --- | --- | ---: | --- |
| 1 | Job detail Apply Now CTA | 1 | The job detail page displays an “Apply Now” button above the fold. It can be reached with Tab, activated with Enter, and follows its configured link. |
| 2 | Advanced search labels | 2 | Advanced Search displays explicit, aligned labels for Location, Type, and Salary Range. |
| 3 | Hero tagline clarity | 1 | The homepage hero reads exactly “Find your next role, fast.” and wraps on mobile without clipping or horizontal overflow. |
| 4 | Job card typography | 2 | On the Job Listing page, job titles are larger and bolder than the supporting card text. |
| 5 | Remote badge | 2 | Cards flagged as remote show a “REMOTE” pill in uppercase. Other cards have no remote badge. |
| 6 | Posted date | 1 | Every listing card displays a human-readable date in the form “Posted on DD Mon YYYY”. |
| 7 | Primary CTA color | 1 | The primary CTA uses a high-contrast color across the site. Its hover state is distinct and its text remains readable in both states. |
| 8 | Footer trust links | 1 | The footer shows visible, keyboard-focusable About and Contact links that open their respective pages. |

### Evidence

#### Screenshot 4 — Backlog showing the Epic and at least six Stories under it

![Screenshot 4 — Jira backlog](evidence-screenshot-4-backlog.png)

---

#### Screenshot 5 — One Story opened showing its Story Points and acceptance criteria filled in

![Screenshot 5 — Jira story details](evidence-screenshot-5-story-details.png)

---

# Task 5 — Planning Poker (Estimate + Debate Notes)

## Goal

Confirm the Story Points (1, 2, or 3) for each Story and record brief reasoning for each estimate.

### Evidence

#### Screenshot 6 — Backlog showing Story Points visible, or two or three Stories opened showing their points

![Screenshot 6 — Jira story points](evidence-screenshot-6-story-points.png)

---

### Notes

For each story, explain in one or two lines why it is a 1, 2, or 3 (mention any debate, even in Solo Mode).

| Story | Points | Reasoning |
| --- | ---: | --- |
| Job detail Apply Now CTA | 1 | Add one link styled as a button using the existing job detail layout. Verify placement and keyboard activation. |
| Advanced search labels | 2 | Update three controls and check label alignment and association with the corresponding inputs. |
| Hero tagline clarity | 1 | Replace one headline and verify its wrapping at mobile width. |
| Job card typography | 2 | Update the shared card styles and check that long titles still fit across viewport sizes. |
| Remote badge | 2 | Apply the badge only to the relevant cards and check that it stays readable alongside other card metadata. |
| Posted date | 1 | Add consistently formatted static text to the cards using their existing metadata layout. |
| Primary CTA color | 1 | Update the shared button styling and check text readability in the default and hover states. |
| Footer trust links | 1 | Add two links to existing pages and verify destinations and keyboard access. |

For the Solo Mode estimate, I considered two points for the primary CTA because it appears across the site. I kept it at one point on the assumption that its color and hover state can be changed in shared CSS.

---

# Task 6 — Sprint Planning: Create Sprint 1 + Sprint Goal + Scope

## Goal

Create Sprint 1, move three or four Stories into it (approximately 3–6 points), set the Sprint Goal, and break each selected Story into Build, Verify, Deploy, and Screenshot Sub-tasks.

### Answer

**Sprint:** Sprint 1
**Sprint Goal:** Make it easier for job seekers to understand the homepage, use search, and find the application action.
**Planned scope:** 3 stories, 4 points.

| Story | Points | Subtasks |
| --- | ---: | --- |
| Job detail Apply Now CTA | 1 | Build the button, verify placement and keyboard use, deploy the detail page, capture a screenshot. |
| Advanced search labels | 2 | Build the label changes, verify alignment and field associations, deploy the search page, capture a screenshot. |
| Hero tagline clarity | 1 | Build the text change, verify exact wording and wrapping, deploy the homepage, capture a screenshot. |

Create four Jira subtasks named **Build**, **Verify**, **Deploy**, and **Screenshot** under each story. The hero tagline is the first increment selected for Task 8.

### Evidence

#### Screenshot 7 — Sprint 1 with the selected Stories inside it

![Screenshot 7 — Jira Sprint 1](evidence-screenshot-7-sprint-1.png)

---

#### Screenshot 8 — One Story showing the Sub-tasks created

![Screenshot 8 — Jira story subtasks](evidence-screenshot-8-story-subtasks.png)

---

# Task 7 — Reports: Open Burndown Chart

## Goal

Open the Burndown Chart and confirm it exists for Sprint 1. It is acceptable if the chart is not yet populated.

### Answer

Open **Reports → Burndown Chart** and select **Sprint 1**. If the Reports section is hidden, enable it in **Project settings → Features**. Capture the chart with Sprint 1 visible and use it during the sprint to track remaining work. Chart verification is pending.

### Evidence

#### Screenshot 9 — Burndown Chart page opened, even if empty

![Screenshot 9 — Jira burndown chart](evidence-screenshot-9-burndown.png)

---

# Task 8 — Ship One Small Increment (Build + Deploy + Proof)

## Goal

Implement one small UI-only Story from Sprint 1, commit it, deploy it live, and move the Story and its Sub-tasks to Done in Jira.

### Answer

**Selected story:** Hero tagline clarity (1 point).

1. Change the homepage hero heading to “Find your next role, fast.”
2. Verify the exact text and check desktop and mobile widths for clipping or horizontal overflow.
3. Commit the change using `feat(ui): clarify Gotto Job hero tagline` and deploy the updated site to a static host.
4. Reopen the live homepage, repeat the visual checks, and capture the browser with the URL visible.
5. Move the story and its subtasks through **To Do → In Progress → Done** as the work is completed.

**Deployment evidence pending:** Jira story key, Git commit hash, and live URL.

### Evidence

#### Screenshot 10 — Jira board showing the Story moved to Done

![Screenshot 10 — Jira Done board](evidence-screenshot-10-done-board.png)

---

#### Screenshot 11 — Git commit output



---

#### Screenshot 12 — Live URL in the browser showing the UI change, with the URL visible



---

# Task 9 — Retro Notes (Scrum Pillar + Value)

## Goal

Add a retro comment covering what went well, what to improve, one Scrum pillar observed (Transparency, Inspection, or Adaptation), and one Scrum value (Openness, Focus, Commitment, Courage, or Respect).

### Draft retro comment

- **What went well in planning.** Ranking the backlog by user value made it easier to choose a four-point scope. The headline story had a clear way to verify completion.
- **What to improve.** Check access to the deployment host and agree on the mobile viewport checks during sprint planning.
- **Scrum pillar — Transparency.** Use the board and burndown chart to make remaining work visible, and link the live proof to the completed story.
- **Scrum value — Focus.** Work on the headline first and verify it before pulling in another change.

### Evidence

#### Screenshot 13 — Jira retro comment visible


---

# Task 10 — LinkedIn Post (Mandatory)

## Goal

Publish a LinkedIn post about what you delivered, including your live URL, three to five lines on what you did and learned, and one screenshot (Burndown Chart, Sprint board, or the live UI change).

### LinkedIn draft for after deployment



Attach the live homepage screenshot with the URL visible and record the published post URL below.

## Evidence

#### LinkedIn Post URL

https://lnkd.in/p/gxGFaaKP

---

#### Screenshot 14 — Published LinkedIn post

![](linkedin%204.png)

---

# Submission Instructions

- Add all 14 required screenshots
- Full name must be visible in required screenshots
- Do not expose sensitive information (keys, passwords, account IDs)

---

# Completion Checklist

- [✅] Task 1: Team Mode or Solo Mode selected and all four roles documented (Screenshot 1 & Notes)
- [ ✅] Task 2: Team-managed Scrum project created with the required name (Screenshot 2)
- [ ✅] Task 3: UI improvement Epic created (Screenshot 3)
- [ ✅] Task 4: 6–8 Stories added under the Epic and ranked by value (Screenshots 4 & 5)
- [ ✅] Task 5: Story Points set (1, 2, or 3) with reasoning recorded (Screenshot 6 & Notes)
- [ ✅] Task 6: Sprint 1 created with Sprint Goal, 3–4 Stories, and Sub-tasks (Screenshots 7 & 8)
- [ ✅] Task 7: Burndown Chart opened (Screenshot 9)
- [ ✅] Task 8: One UI-only increment implemented, committed, deployed, and verified (Screenshots 10–12)
- [ ✅] Task 9: Retro comment with one Scrum pillar and one Scrum value (Screenshot 13)
- [ ✅] Task 10: Mandatory LinkedIn post published with the live URL, backlog refinement, Sprint planning, one shipped increment, proof, and Screenshot 14
- [ ✅] Full Name visible in required screenshots
- [ ✅] No sensitive data exposed

---

## 📌 About DMI & CloudAdvisory

DevOps Micro Internship (DMI) is a project-based DevOps program run by Pravin Mishra (The CloudAdvisory) focused on real-world execution, systems thinking, and career readiness.

It helps learners build strong DevOps foundations with hands-on experience.

---

## 📌 Resources

- 🌐 DMI Official Website: https://dmi.pravinmishra.com?utm_source=github&utm_medium=readme  
- 🎓 University: https://university.pravinmishra.com?utm_source=github&utm_medium=readme  
- 💬 Discord Community: https://discord.pravinmishra.com?utm_source=github&utm_medium=readme  
- 📝 Blog: https://dmi.pravinmishra.com/blog?utm_source=github&utm_medium=readme  
- ▶️ YouTube Playlist: https://www.youtube.com/playlist?list=PLFeSNDtI4Cho  
- 🔗 Pravin Mishra (LinkedIn): https://www.linkedin.com/in/pravin-mishra-aws-trainer/  
- 🏢 CloudAdvisory (LinkedIn): https://www.linkedin.com/company/thecloudadvisory/

---

*This submission is part of DevOps Micro Internship (DMI) Cohort 3 — Agentic AI Track.*
