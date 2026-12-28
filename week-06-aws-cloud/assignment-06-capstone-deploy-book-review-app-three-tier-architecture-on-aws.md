# Assignment 6 — Capstone Assignment — Deploy Book Review App (Three-Tier Architecture) on AWS

Part of the DevOps Micro Internship (DMI) Cohort 3 with Agentic AI

---

## Purpose

This is the most important assignment of the course. You will deploy the Book Review App in a fully production-style three-tier architecture on AWS: a Next.js Web Tier behind Nginx and a public ALB, a private Node.js/Express App Tier behind an internal ALB, and a private Multi-AZ MySQL RDS database with a read replica. You are expected to design, deploy, isolate, debug, and document the result independently.

## Current Status — December 28, 2026

A proposed local architecture diagram and honest design notes are prepared. No AWS resources were created because the account has an unresolved payment/signup issue and paid activation was not authorized. The application source, deployment, endpoint, screenshots, and LinkedIn post remain pending. The diagram does not represent live infrastructure.

---

# Task 1 — Architecture Diagram

## Goal

Create an architecture diagram showing the custom VPC (10.0.0.0/16), the six subnets across two Availability Zones (two public Web Tier, two private App Tier, two private Database Tier), the public ALB, Web Tier EC2/Nginx, internal ALB, private App Tier EC2, private Multi-AZ RDS with its read replica, and the permitted traffic flow.

### Evidence

#### Diagram image or link

![Proposed Book Review three-tier architecture (design only; not deployed)](./diagrams/assignment-06-book-review-three-tier-proposed.svg)

---

# Task 2 — AWS Region & Services Used

## Goal

Record the AWS Region used and list every AWS service used across networking, compute, load balancing, security, and the database.

### Notes

**Region:**

Proposed region: `ap-southeast-1` (Singapore), matching the region used for the Week 6 AWS preparation. No capstone resources were deployed.

---

**Services:**

Planned services: Amazon VPC, subnets, Internet Gateway, route tables, security groups, EC2, public and internal Application Load Balancers, Amazon RDS for MySQL, and a MySQL read replica. This is a proposed list, not a record of services used in a live deployment.

---

# Task 3 — Public Entry Point

## Goal

Confirm the Book Review App loads through the public ALB DNS name.

### Evidence

#### Public ALB DNS

Not available; no public ALB was deployed.

---

# Task 4 — Evidence Screenshots

## Goal

Capture visual proof of every tier and load balancer.

### Evidence

#### Web EC2

Pending: no AWS deployment was performed, so deployment evidence is not available.

---

#### App EC2

Pending: no AWS deployment was performed, so deployment evidence is not available.

---

#### Public ALB

Pending: no AWS deployment was performed, so deployment evidence is not available.

---

#### Internal ALB

Pending: no AWS deployment was performed, so deployment evidence is not available.

---

#### RDS + Replica

Pending: no AWS deployment was performed, so deployment evidence is not available.

---

#### App UI proof

Pending: no AWS deployment was performed, so deployment evidence is not available.

---

# Task 5 — Summary

## Goal

Summarize what worked in the final deployment, the issues encountered and how each was fixed, and the tools or sources used to research and debug.

### Notes

**What worked:**

The three-tier architecture was documented in a local design diagram. No cloud application was deployed or tested, so there is no live functionality to claim.

---

**Issues + fixes:**

AWS signup reported a payment-information problem, and the account owner did not authorize paid-plan activation. The deployment was stopped before creating resources; no infrastructure fix or deployment test was performed.

---

**Tools/sources used:**

The assignment specification, a locally prepared architecture diagram, and read-only AWS CLI account/service checks. No credentials or payment details are included in this submission.

---

# LinkedIn Post (Required)

## Goal

Publish a LinkedIn post sharing the capstone deployment, including the public ALB DNS (or a redacted screenshot), three to five lines on what you built and why it is production-style, and one proof screenshot.

## Evidence

#### LinkedIn Post URL

Not published; deployment and proof screenshot are pending.

---

#### Screenshot of LinkedIn post

Pending: no AWS deployment was performed, so deployment evidence is not available.

---

# Submission Instructions

- Add all required screenshots and links in your submission
- Do not expose passwords, RDS credentials, connection strings, private keys, or account IDs

---

# Completion Checklist

- [✅] Task 1: Proposed architecture diagram prepared (design only; deployment remains pending)
- [✅] Task 2: Proposed AWS Region and planned services documented (no resources deployed)
- [ ] Task 3: Public ALB DNS confirmed working
- [ ] Task 4: All six evidence screenshots captured (Web Tier, App Tier, both ALBs, RDS + replica, app UI)
- [✅] Task 5: Status summary completed honestly (no deployment or infrastructure fixes claimed)
- [ ] LinkedIn post published and URL submitted
- [ ] App Tier and Database Tier confirmed not publicly accessible
- [✅] No sensitive data exposed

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
