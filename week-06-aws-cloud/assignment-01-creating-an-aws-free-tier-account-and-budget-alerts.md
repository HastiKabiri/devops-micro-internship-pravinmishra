# Assignment 1 — Creating an AWS Free Tier Account & Setting Up Budget Management and Alerts

Part of the DevOps Micro Internship (DMI) Cohort 3 with Agentic AI

---

## Purpose

In this assignment, you will create your own AWS Free Tier account and configure budget management with cost alerts. This is an important first step: it lets you follow along with the rest of the course, and the alerts help ensure you do not exceed your budget.

---

# Task 1 — Sign Up for AWS and Access the Console

## Goal

Create your AWS Free Tier account, select the Basic Support Plan (Free), and log in to the AWS Management Console.

> No screenshot required for this task. Completion is verified through Task 2.

---

# Task 2 — Create a Monthly Cost Budget with Alerts

## Goal

In the Billing Dashboard, create a monthly Cost Budget with a name, amount, and start month, then configure alert thresholds (e.g. 50%, 80%, 100%) and a notification email address.

### Evidence

#### Screenshot 1 — AWS Budget setup page showing the budget name, budget amount, and alert thresholds

![AWS budget setup showing the budget name, $10 monthly amount, and 50%, 80%, and 100% actual-cost alerts](./screenshots/aws-budget-setup.png)

**Evidence status:** The recurring $10 monthly Cost Budget was created for December 2026 with actual-cost alerts at 50%, 80%, and 100%. AWS reports the alert recipient as pending email verification; notifications will not arrive until that address is verified. The screenshot masks the account control and does not show the recipient address.

### Cost safety check — December 15, 2026

When checked, the AWS Bills page showed an estimated December total of **$0.00**, and the budget showed **$0.00 spent of $10.00**. This is only a point-in-time estimate, not a guarantee of no future charges: usage can be delayed, Free Tier limits can be exceeded, and the budget sends alerts rather than blocking spending. The alert recipient is not yet verified, so do not rely on email alerts until AWS confirms it. No paid plan or service was intentionally purchased or launched for this assignment. Avoid starting paid resources or subscriptions, and check AWS Bills and Free Tier usage regularly.

---

### Notes

Answer the following in your own words:

**1. Why is it important to set up budget alerts when using an AWS account?**

Budget alerts give me an early warning when my actual or forecasted AWS costs approach the limit I chose. I can investigate which services are generating costs and decide whether to reduce or stop usage before the bill grows unexpectedly. Alerts are notifications, not a spending cap, and cost data can be delayed, so I still need to monitor usage and stay within Free Tier limits.

---

# Task 8 — Share Your Progress on WhatsApp

## Goal

Publish the automatically generated DMI Leaderboard progress message as a WhatsApp Status.

### Steps

1. Open the DMI Leaderboard and find your name.
2. Select **Share your progress**, then choose the WhatsApp icon.
3. Review the generated rank and personal progress link, then publish it as your WhatsApp Status.

### Evidence

#### Screenshot 2 — Published WhatsApp Status

![Published WhatsApp Status with AWS progress text and a DMI progress link](./screenshots/whatsapp-status.png)


Linkedin post :https://lnkd.in/p/g2e8yydU
Screenshot : ![](./screenshots/linkedin.png)


---

# Submission Instructions

- Add the required screenshot in your submission
- Submit Screenshot 1 for the AWS budget and Screenshot 2 for the published WhatsApp Status
- Do not expose sensitive billing, card, identity, or account information

---

# Completion Checklist

- [✅] AWS account creation and console access are documented in [Week 3 Assignment 1](../week-03-linux-and-bash-for-devops/assignment-01-aws-free-tier-account-setup.md)
- [✅] Confirmed the Basic Support Plan (Free) is selected
- [ ] Phone and identity verification status confirmed; the account setup note below says these items remain unverified
- **Account setup note (December 15, 2026):** The AWS registration page says the account setup may be incomplete or the account may currently be on the Free account plan; it does not identify which applies. The Customer verification page says no customer verification action is required for this account, but that is not proof of signup phone or identity verification. These checklist items remain unverified. No upgrade or paid plan was selected.
- [✅] Logged in to the AWS Management Console for this assignment
- [✅] Opened the Billing Dashboard and visited the AWS Free Tier page
- [✅] Monthly Cost Budget created: **Monthly AWS Budget**, $10/month, starting December 2026
- [✅] Actual-cost budget alerts configured at 50%, 80%, and 100%; recipient email verification is pending
- [✅] Screenshot captured showing budget name, amount, and thresholds (Screenshot 1)
- [✅] Published the DMI Leaderboard progress message as a WhatsApp Status
- [✅] Screenshot captured showing a published WhatsApp Status and DMI progress link (Screenshot 2); leaderboard rank is not shown
- [✅] Notes question answered
- [✅] No sensitive billing or account information exposed in Screenshot 1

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
