# Assignment 5 — AI-Assisted Sprint Health Report via Jira MCP

Part of the DevOps Micro Internship (DMI) Cohort 3 with Agentic AI

---

## Purpose

In this assignment, you will connect Claude Code to your Jira board through an MCP server, the same way you connected it to GitHub in Week 2, and build a read-only `/sprint-health` skill. The skill reads your current sprint through Jira's API and reports sprint velocity, stories at risk of missing the sprint, and items missing an estimate — but it must never create, edit, comment on, or transition a single ticket itself. You will prove that boundary holds by making a real change on the board yourself and confirming the skill only ever reports, never acts.

---

# Task 1 — Create a Jira API Token

## Goal

Generate an API token from your Atlassian account that the MCP server will use to authenticate with your Jira site. Do not screenshot the token value itself.

### Evidence

#### Screenshot 1 — Jira API token creation confirmation page showing the token name, with the token value not visible

![Screenshot 1 - Jira API token name, with the token value not visible](./screenshots/assignment-05/screenshot-1-jira-api-token.png)

**Evidence status:** Complete — the token was created and its name is visible in the account's token list; the token value is not shown.

### Notes You Must Write (Very Important):

Why does the MCP server need your site URL and account email in addition to the token?

The site URL identifies the exact Atlassian/Jira instance to connect to, while the account email identifies the Atlassian account that owns the token and is used as the authentication username. The API token is the password-like credential. Together, the URL, email, and token allow the MCP server to authenticate and request data only for the accessible Jira site and projects. The token is not sufficient by itself because Jira must know both the account and the instance to authorize the request.

---

# Task 2 — Create .mcp.json at the Project Root

## Goal

Create or update `.mcp.json` at your project root with a Jira MCP server block, following the same shape as the GitHub MCP server you configured in Week 2.

### Evidence

#### Screenshot 2 — `.mcp.json` showing the Jira server configuration

![Screenshot 2 - Jira MCP configuration](./screenshots/assignment-05/screenshot-2-mcp-json.png)

The screenshot shows the Jira server block without credentials; authentication values remain in the local settings file.

### Notes You Must Write (Very Important):

Compare this jira block to the github block from Week 2 Assignment 5. The GitHub server ran via npx (a Node.js package); this one runs via uvx (a Python package) — what stays exactly the same shape despite that difference, and why doesn't Claude Code care which language a given MCP server is written in?

Both blocks use the same MCP configuration shape: a server name, a command, argument arrays, and an `env` object. The package launcher differs (`npx` for a Node.js package and `uvx` for a Python package), but Claude Code communicates with both servers through the MCP protocol over the process interface. Claude Code does not need to use the server's implementation language because MCP standardizes the exposed tools and their inputs and outputs.

---

# Task 3 — Add Your Credentials to settings.local.json

## Goal

Add your Jira site URL, account email, and API token to `.claude/settings.local.json`, and confirm that file is listed in `.gitignore` so it is never committed.

### Evidence

#### Screenshot 3 — `settings.local.json` showing the `env` section, with the token field covered

![Screenshot 3 - Jira credentials in settings.local.json with token covered](./screenshots/assignment-05/screenshot-3-settings-local-json.png)

The Jira URL, username, and API token are configured in the gitignored local settings file. The token must remain masked in screenshots and must never be committed.

### Notes You Must Write (Very Important):

Why must JIRA_API_TOKEN live in settings.local.json and never in .mcp.json?

`settings.local.json` is local and gitignored, so it can hold machine-specific credentials without publishing them. `.mcp.json` is configuration that may be committed and shared with the project. Keeping a token in `.mcp.json` would risk exposing a reusable credential in Git history or with every repository collaborator. Environment variables keep secrets separate from server launch configuration and still allow the MCP process to receive the credential.

---

# Task 4 — Verify the Connection with /mcp

## Goal

Restart Claude Code and confirm the Jira MCP server shows as connected.

### Evidence

#### Screenshot 4 — `/mcp` output showing `jira: connected`

**Evidence status:** In progress — read-only Jira MCP calls succeeded in Claude Code after the local tool permissions were configured, but `claude mcp list` still reports `jira: uvx mcp-atlassian - Pending approval`. The requested `/mcp` screenshot showing `jira: connected` is still missing.

---

# Task 5 — Run a Live Query to Prove Real Board Data

## Goal

Ask Claude to list the issues in your current active sprint through the Jira MCP connection, and confirm the result matches what you see on your live board in the browser.

### Evidence

#### Screenshot 5 — Claude's live Jira MCP query and the Jira board used to verify it

![Screenshot 5 - Live Jira sprint board](./screenshots/assignment-05/screenshot-5-live-sprint-board.png)

![Screenshot 5 - Claude's live Jira MCP issue inventory](./screenshots/assignment-05/screenshot-5-live-sprint-query.png)

**Live DMIWHK Sprint 1 data returned by Claude's read-only Jira MCP query**

| Issue Key | Summary | Issue Type | Status | Assignee | Story Points | Priority |
| --- | --- | --- | --- | --- | ---: | --- |
| DMIWHK-7 | S1 — Update site header text | Story | To Do | Hasti Kabiri | 2 | Medium |
| DMIWHK-10 | S4 — Footer with version and date | Story | To Do | Hasti Kabiri | 2 | Medium |
| DMIWHK-8 | S2 — Primary button color refresh | Story | Done | Hasti Kabiri | 2 | Medium |

**Sprint summary**

- Sprint name: `DMIWHK Sprint 1`
- Sprint issues returned: 3
- Total story points: 6
- To Do: 2 issues / 4 points
- In Progress: 0 issues / 0 points
- Done: 1 issue / 2 points
- Unassigned issues: None
- High or Highest priority issues not Done: None

The sprint-issues endpoint returned the three stories shown above. The expanded health report also listed their eight related subtasks: 11 work items total, with 10 To Do, 0 In Progress, and 1 Done. The subtasks had no estimates or descriptions.

### Notes You Must Write (Very Important):

How did you confirm this was real board data and not something Claude guessed?

The issue keys, summaries, statuses, assignees, story points, and priorities returned by the Claude Jira MCP query were compared with the live `DMIWHK Sprint 1` browser board and matched. Claude Code also confirmed that the sprint-issues endpoint and JQL search returned the same three stories. The `/mcp` screen still says `Pending approval`, so the separate connection-status evidence remains outstanding.

---

# Task 6 — Build the /sprint-health Skill

## Goal

Create a `/sprint-health` skill restricted to read-only Jira tools plus `Read`, with no issue-mutating tools and no `Write`. Run it and confirm it produces a report covering sprint velocity, at-risk stories, and items missing an estimate.

### Evidence

#### Screenshot 6 — `SKILL.md` frontmatter showing `allowed-tools` limited to read-only Jira tools plus `Read`, with `disable-model-invocation: true`

![Screenshot 6 - Read-only sprint-health skill frontmatter](./screenshots/assignment-05/screenshot-6-skill-frontmatter.png)

#### Screenshot 7 — `/sprint-health` output showing the full triage report against your real sprint

![Screenshot 7 - Live sprint-health triage report](./screenshots/assignment-05/screenshot-7-sprint-health-report.png)

**Evidence status:** Complete — `/sprint-health` ran against live Jira data using read-only tools. The report found `DMIWHK Sprint 1` still marked active after its 6 Nov 2026 end date, with 2 of 6 story points Done, two stories still To Do, and no story-level missing estimates or acceptance criteria reported. The report also surfaced eight related subtasks with incomplete details; it made no Jira changes.

### Notes You Must Write (Very Important):

1. Which Jira MCP tools does this skill's allowed-tools list include, and which mutating tools (create issue, update issue, transition issue, add comment) does it deliberately exclude?

The allowed tools are `mcp__jira__jira_search`, `mcp__jira__jira_search_fields`, `mcp__jira__jira_get_issue`, `mcp__jira__jira_get_sprint`, `mcp__jira__jira_get_board`, `mcp__jira__jira_get_agile_boards`, `mcp__jira__jira_get_sprints_from_board`, `mcp__jira__jira_get_sprint_issues`, and `Read`. The skill deliberately excludes Jira mutation tools such as create issue, update issue/edit fields, transition issue/status, and add comment. It also excludes `Write`, so it cannot modify workspace files or act as a general write tool.

2. Why does a Scrum Master need this restriction more than almost any other role in this course?

A Scrum Master is responsible for the integrity of sprint information and the human process around prioritizing work, estimating, assigning ownership, and changing status. An AI that could silently move or edit tickets could undermine accountability, create misleading sprint metrics, or take operational decisions before the team has discussed them. Read-only access lets the Scrum Master use an evidence-based report while retaining final control over every board change.

---

# Task 7 — Prove the Skill Never Mutates the Board

## Goal

Manually update one ticket on your board in the browser (for example, move a story to "Done" or add a missing estimate), then run `/sprint-health` again and confirm the new report reflects your change — proving the skill only ever reads live state and never wrote to the board itself.

### Evidence

#### Screenshot 8 — Second `/sprint-health` run showing the report now reflects your manual board change

**Evidence status:** Pending — a manual board change has not yet been combined with a second verified `/sprint-health` run.

### Notes You Must Write (Very Important):

Map this assignment to Gather → Analyze → Human Act → Verify from Week 3 Assignment 6. Which step did you perform manually in the browser, and why must that step stay human?

The Jira MCP and `/sprint-health` skill perform the Gather and Analyze steps. I perform **Human Act** manually in the browser by moving a ticket, adding an estimate, or editing another sprint field after deciding that the action is appropriate. I then rerun the skill for **Verify**, confirming that the report reflects the live board. Human Act must remain human because board changes affect team commitments and priorities, require context and judgment, and must preserve a clear accountable owner for operational decisions.

---

# Submission Instructions

Complete all tasks in sequence.

Your submission must include:
- All 8 required screenshots
- All the required notes

---

# LinkedIn Submission

## Published Caption

This time, I built a `/sprint-health` skill using Claude Code and Jira MCP to analyze live sprint data and identify at-risk stories, missing estimates, and sprint progress. ✨

One thing I found particularly important was keeping the AI **read-only**. It can analyze and highlight issues, but the final decisions stay with the human.

Learning to build AI tools is one thing; learning to build them responsibly is just as important. 🤝🏻

P.S. This post is part of the DevOps Micro Internship (DMI) — Campus — by **[Pravin Mishra](https://www.linkedin.com/in/pravin-mishra-aws-trainer/)** and **[Anjana Muthunayake](https://www.linkedin.com/in/anjana-muthunayake/)**.

My graded progress is public: https://dmi.pravinmishra.com/s/HastiKabiri.html

Start your DevOps journey: https://dmi.pravinmishra.com/?utm_source=student&utm_medium=ps-linkedin&utm_campaign=campus

#DMIByPravinMishra #AgenticAI #ClaudeCode #DevOps #Agile

- Week 5, Assignment 5

## LinkedIn Evidence

- LinkedIn post URL: https://lnkd.in/p/gAaiPpp3
- Direct LinkedIn post URL: https://www.linkedin.com/posts/hasti-kabiri-717551306_dmibypravinmishra-agenticai-claudecode-share-7538502457564344322-wYH7/
- LinkedIn post screenshot:

![Published LinkedIn post](./screenshots/assignment-05/screenshot-linkedin-post.png)

- `/sprint-health` report screenshot: [Screenshot 7](./screenshots/assignment-05/screenshot-7-sprint-health-report.png)

---

# Completion Checklist

- [✅] Task 1: Jira API token created, value never screenshotted (Screenshot 1)
- [✅] Task 2: `.mcp.json` has the jira server block (Screenshot 2)
- [✅] Task 3: Jira credentials stored in gitignored `settings.local.json`, token redacted in Screenshot 3
- [ ] Task 4: `/mcp` shows the Jira server connected (Screenshot 4)
- [✅] Task 5: Live Claude/MCP query returned real sprint data and was verified against the browser (Screenshot 5)
- [✅] Task 6: `/sprint-health` skill created with correct read-only `allowed-tools` and run against live data (Screenshots 6–7)
- [ ] Task 7: Re-run `/sprint-health` after the manual board change and replace the evidence with the Claude verification output (Screenshot 8)
- [✅] Skill mutation safety: allowed tools exclude Jira mutations and the report run made no Jira changes
- [✅] Reflection answered (Notes)
- [✅] No API token value exposed
- [✅] LinkedIn post published: https://lnkd.in/p/gAaiPpp3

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
