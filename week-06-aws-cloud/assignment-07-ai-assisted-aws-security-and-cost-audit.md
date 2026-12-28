# Assignment 7 — AI-Assisted AWS Security and Cost Audit

Part of the DevOps Micro Internship (DMI) Cohort 3 with Agentic AI

---

## Purpose

In this assignment, you will build a read-only Bash script that audits the AWS resources you deployed earlier this week — your S3 static site, EC2 instance(s), security groups, RDS database, and EBS volumes — for common security and cost misconfigurations.

You will then connect that script to Claude Code as a reusable `/aws-audit` skill that explains what it found and recommends a fix, without ever making the fix itself.

Finally, you will find a real misconfiguration in your own account, apply the fix yourself, and prove it worked with a second audit run.

## Current Work Status — December 28, 2026

Local safety instructions, audit script, skill definition, notes, and a baseline report are in [`assignment-07-workspace/`](./assignment-07-workspace/). On December 28, 2026, `bash -n scripts/aws-audit.sh` and the mock suite `bash tests/test-audit.sh` both passed in Git Bash. The suite verified the expected HEALTHY, FAIL, and WARN outcomes using a mock AWS CLI; it did not contact AWS. The recorded live read-only baseline was **WARN** for all five checks: S3 returned `NotSignedUp`, while EC2, RDS, and EBS returned `OptInRequired` in `ap-southeast-1`. These checks were unassessed, not passes. A later read-only check from the current local execution environment could not authenticate, so it did not refresh the AWS baseline. No AWS resources were changed, no misconfiguration was deliberately introduced, and no remediation was run. Claude Code screenshots and the LinkedIn post were not created.

---

# Task 1 — Confirm Your AWS Resources and Set Up Your Workspace

## Goal

Confirm your AWS CLI is authenticated and can see the S3 bucket, EC2 instance(s), and RDS instance you built earlier this week, then create a workspace folder for this assignment.

### Evidence

#### Screenshot 1 — Output of `aws s3 ls`, the EC2 instance table, and the RDS instance table (blur the Account ID if visible)

Pending: this screenshot was not captured; no authentic session evidence is available.

---

#### Screenshot 2 — Output of `pwd` and `find . -maxdepth 4 -type d | sort`

Pending: this screenshot was not captured; no authentic session evidence is available.

---

### Notes You Must Write (Very Important)

**1. Which resources from this week's earlier assignments did you see in the listings?**

The audit could not confirm any resources. S3 returned `NotSignedUp`; EC2, RDS, and EBS returned `OptInRequired` in the selected region. I treated those as unavailable checks rather than assuming there were no resources or reporting a pass.

**2. Why must you confirm your resources exist before writing an audit script against them?**

I need to confirm the resources exist so the audit checks the right targets and can distinguish an empty account from an unavailable service or failed API request. Otherwise, a missing listing could be mistaken for a safe configuration.

---

# Task 2 — Define Safety Rules in CLAUDE.md

## Goal

Create a `CLAUDE.md` in your workspace that tells Claude the audit script is read-only, that it must never run a command that creates, modifies, or deletes an AWS resource, and that any remediation must be recommended, never executed automatically.

### Evidence

#### Screenshot 3 — `CLAUDE.md` open in VS Code showing all four sections

Pending: this screenshot was not captured; no authentic session evidence is available.

---

### Notes You Must Write (Very Important)

**1. Why should Claude never be given permission to run `revoke-security-group-ingress` itself, even if the fix is obviously correct?**

Removing an ingress rule can lock out a legitimate user or interrupt a service. A human who knows the account's intended access must review the exact rule and impact before applying any change.

**2. Which rule prevents Claude from claiming a finding that the report does not support?**

The rule to report only evidence returned by the audit, and to label unavailable checks as WARN/not assessed, prevents unsupported findings.

---

# Task 3 — Plan the Audit with Claude Code

## Goal

Ask Claude Code to propose a read-only audit plan covering five checks — S3 public-access settings, security groups open to the whole internet on SSH and MySQL ports, RDS public accessibility, and EBS volume encryption — without creating or editing any file yet.

### Evidence

#### Screenshot 4 — Claude Code showing the five-check plan

Pending: this screenshot was not captured; no authentic session evidence is available.

---

### Notes You Must Write (Very Important)

**1. Which part of this task represents the Gather phase?**

The Gather phase is the read-only AWS CLI inspection: list S3 buckets and inspect their public-access controls; describe security groups for world-open TCP 22 and 3306; describe RDS instances for public access; and describe EBS volumes for encryption.

**2. Did every proposed command start with `describe-`, `get-`, or `list-`? Why does that matter?**

Yes. The plan uses only `list`, `get`, and `describe` operations. Those read-only operations gather configuration without creating or changing resources.

---

# Task 4 — Build the AWS Audit Script

## Goal

Write a Bash script that runs the five checks from Task 3 using only read-only AWS CLI calls, writes a PASS/WARN/FAIL report to a file, and exits with a different code depending on the overall result.

Make it executable and confirm it has no syntax errors.

### Evidence

#### Screenshot 5 — Top section of `aws-audit.sh` showing the variables and the checks array

Pending: this screenshot was not captured; no authentic session evidence is available.

---

#### Screenshot 6 — One check function (for example `check_ssh_open_to_world`) showing the AWS CLI call and conditional

Pending: this screenshot was not captured; no authentic session evidence is available.

---

#### Screenshot 7 — Output of `bash -n scripts/aws-audit.sh` and `ls -l scripts/aws-audit.sh`

Pending: this screenshot was not captured; no authentic session evidence is available.

The syntax check passed, and `bash tests/test-audit.sh` passed all three mock scenarios (HEALTHY, FAIL, and WARN). These local checks do not count as live AWS evidence.

---

### Notes You Must Write (Very Important)

**1. What is stored in the checks array, and how does the loop use it?**

The `CHECKS` array stores the five Bash check-function names. The loop calls each function in order, and each function writes a PASS, WARN, or FAIL result to the local report.

**2. Why does every AWS CLI call in this script use `--query` and `--output text` instead of parsing raw JSON?**

The AWS CLI `--query` selects only the fields needed for each check, and `--output text` gives the script a small, predictable result to inspect. That avoids parsing a full JSON response for these checks.

**3. Why does the script use different exit codes for HEALTHY, WARN, and FAIL?**

The exit codes let a caller distinguish a healthy audit (`0`), an incomplete audit that needs attention (`1`), and a confirmed finding (`2`) without interpreting the whole report first.

---

# Task 5 — Run the Baseline Audit

## Goal

Run the script against your live AWS account and capture the current state before making any changes.

### Evidence

#### Screenshot 8 — Output of `./scripts/aws-audit.sh` showing your Full Name and all five checks

Pending: this screenshot was not captured; no authentic session evidence is available.

---

#### Screenshot 9 — Output showing the captured exit code and final summary

Pending: this screenshot was not captured; no authentic session evidence is available.

---

### Notes You Must Write (Very Important)

**1. What is the overall status of your baseline audit?**

The baseline status is **WARN**. The report is saved at [`assignment-07-workspace/reports/aws-audit-report.txt`](./assignment-07-workspace/reports/aws-audit-report.txt).

**2. Did any check return FAIL or WARN? If so, which one, and what evidence did it show?**

All five checks returned WARN, not FAIL: S3 is not signed up for the account, and the EC2 security-group, RDS, and EBS API checks returned `OptInRequired` in `ap-southeast-1`. The security settings could not be assessed, so these results do not establish that the account is clean.

**3. If every check passed, what does that tell you about the security posture of your account so far?**

There were no all-PASS results. In general, a fully passing report would mean only that the checked configuration met these specific checks in the selected region at that time; it would not prove the entire account is secure.

---

# Task 6 — Build and Run the /aws-audit Skill

## Goal

Turn the script into a Claude Code skill named `/aws-audit` that runs the script, reads the report, and explains every finding along with its estimated cost or security risk — with tool access restricted so it can never modify your AWS account.

### Evidence

#### Screenshot 10 — `SKILL.md` showing the frontmatter, tool restrictions, and safety rules

Pending: this screenshot was not captured; no authentic session evidence is available.

---

#### Screenshot 11 — `/aws-audit` output showing findings, cost/risk impact, and a recommended remediation command (or a clean report if your baseline passed everything)

Pending: this screenshot was not captured; no authentic session evidence is available.

---

### Notes You Must Write (Very Important)

**1. Why does this skill have Bash, Read, and Grep, but not Write?**

The skill needs Bash only to run the audit script and Read/Grep to inspect its local report. It does not need Write to explain findings, and omitting Write helps keep the workflow from changing the audit files or evidence.

**2. What part is performed by Bash, and what part is performed by Claude?**

The Bash script gathers the configuration and classifies checks. The AI explains the report's evidence and context; it must not call AWS or run a suggested fix.

**3. Why is estimating cost/risk impact something the AI adds on top of a plain PASS/FAIL script?**

PASS/FAIL alone does not explain the practical impact or priority of a result. Risk context can help a person decide what to investigate first, but the AI must not invent a numeric cost when the report has no usage data.

---

# Task 7 — Fix a Real Finding and Re-Verify

## Goal

Pick one real finding from your baseline report (or deliberately open a security group rule if your baseline was fully clean), apply the fix yourself in a separate terminal — scoped to your own IP address, not the whole internet — then rerun the script to prove the finding is resolved.

### Evidence

#### Screenshot 12 — Output of the `revoke-security-group-ingress` and `authorize-security-group-ingress` commands you ran yourself

Not applicable: the baseline had no assessable real finding, so no security-group remediation was run.

---

#### Screenshot 13 — Rerun of `./scripts/aws-audit.sh` showing the finding is now PASS

Not available: no finding was remediated, so there is no post-remediation audit result.

---

### Notes You Must Write (Very Important)

**1. Which exact finding did you fix, and what command did you run?**

None. The baseline could not assess the security settings, so I did not run a remediation command or change any resource.

**2. Why did you scope the new rule to your own IP address instead of leaving it open to `0.0.0.0/0`?**

Task 7 is blocked because no real security-group finding was accessible to fix. If a real rule is reviewed and approved later, scoping it to the administrator's current IP rather than `0.0.0.0/0` or `::/0` limits who can connect.

**3. Did Claude execute the remediation command, or did you? Why does that matter?**

Claude did not execute a remediation command, and I did not run one either. There was no confirmed finding to remediate; keeping changes human-approved prevents an unsupported or harmful change.

**4. Which phase of the Agentic Loop does the Bash script represent? Which phase does Claude's explanation represent? Which phase is you running the fix?**

The Bash script represents Gather. The AI's evidence-based explanation represents Interpret. A human performs any approved fix, and the audit script then rechecks it. No fix or reverification after a fix occurred here.

---

# LinkedIn Post (Required)

## Goal

Create a LinkedIn post including:

- What you built: a read-only AWS audit script and a Claude Code `/aws-audit` skill
- One real finding you caught and fixed in your own account
- What the workflow demonstrated: evidence gathering, AI-assisted cost/risk analysis, human-approved remediation, and reverification
- Screenshot of the finding before the fix
- Screenshot of the same check passing after the fix
- Write 4–6 lines in your own words

Suggested tags:

`#DMIByPravinMishra #AWS #AgenticAI #ClaudeCode #DevOps`

### Evidence

#### LinkedIn Post URL

Not published; remediation and deployment evidence are incomplete.

---

#### Screenshot of Published LinkedIn Post

Pending: this screenshot was not captured; no authentic session evidence is available.

---

# Submission Instructions

Complete all tasks in sequence.

Your submission must include:

- All 13 required task screenshots
- Answers to every **Notes You Must Write** question
- `CLAUDE.md`
- `scripts/aws-audit.sh`
- `.claude/skills/aws-audit/SKILL.md`
- `reports/aws-audit-report.txt` baseline report and the reverified report from Task 7
- GitHub folder or repository URL containing the assignment files
- Your Full Name visible in the required outputs
- LinkedIn post URL
- Screenshot of the published LinkedIn post

Submit only a Google Doc link.

Add the GitHub URL inside the Google Doc.

Follow the Assignment Submission Guidelines.

---

# Completion Checklist

- [ ] Task 1: AWS resources confirmed and workspace created (Screenshots 1–2)
- [✅] Local audit workspace created; AWS resources could not be confirmed
- [✅] `CLAUDE.md` created with project context and safety rules; screenshot still pending
- [ ] Task 3: Claude produced a read-only five-check audit plan before any script existed (Screenshot 4)
- [✅] `scripts/aws-audit.sh` built and executable; syntax check and all three mock test scenarios pass
- [ ] Task 4 code screenshots (Screenshots 5–7)
- [✅] Read-only baseline captured in the report with Full Name; all five checks WARN/not assessed
- [ ] Task 5 run screenshots (Screenshots 8–9)
- [✅] `.claude/skills/aws-audit/SKILL.md` created with Bash limited to the audit script and no Write permission
- [ ] Task 6 skill invocation screenshots (Screenshots 10–11)
- [ ] Task 7: A real finding was fixed by you and reverified as PASS (Screenshots 12–13)
- [✅] Skill never executed a remediation command
- [ ] New security group rule is scoped to your own IP, not `0.0.0.0/0`
- [ ] All 13 required task screenshots are included
- [✅] All "Notes You Must Write" questions are answered in your own words
- [✅] No AWS credentials or unblurred account IDs exposed
- [ ] LinkedIn post published and URL submitted
- [ ] GitHub URL included in the Google Doc
- [ ] Google Doc is accessible
- [ ] Link tested in incognito mode

---

# Final Submission

Submit only your Google Doc link.

### Question

Based on the instructions and tasks above, submit your completed document with all required explanations, screenshots, reports, script file, skill file, and GitHub URL.

Not available; a Google Doc was not created or shared.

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
