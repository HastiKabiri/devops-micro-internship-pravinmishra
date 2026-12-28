# Assignment 3 — Deploy Mini Finance Website on AWS Virtual Machine

Part of the DevOps Micro Internship (DMI) Cohort 3 with Agentic AI

---

## Purpose and Current Status

This assignment deploys the Mini Finance static website to Ubuntu on Amazon EC2 with Nginx. The application source has been cloned locally for preparation, but no EC2 instance has been launched and no AWS deployment has been performed. On December 15, 2026, AWS CLI account information reported the account state as **ACTIVE**, but `ec2 describe-instances` returned `OptInRequired`, meaning EC2 is not currently available to this account. The selected Singapore region (`ap-southeast-1`) is enabled by default, so this is not a regional opt-in issue. Cost Explorer returned `SubscriptionRequiredException`, so billing could not be checked through the CLI. AWS's [service access troubleshooting guidance](https://repost.aws/knowledge-center/error-access-service) directs root users to update the account subscription; if account signup is incomplete, payment verification or a support-plan choice may also be required. No instances or other EC2 resources were created.

The existing AWS console has a Free Tier dashboard, but it currently shows **0 service offers in use**. A separate AWS signup page states that this account is not eligible for the new-account Free plan and that selecting **Confirm** accepts a paid, pay-as-you-go plan. I did not confirm that plan or launch resources because I do not want unexpected charges. EC2 compute, EBS storage, public IPv4, and data transfer may incur charges; Free Tier alerts are not a spending cap.

## Local Preparation

- The application repository was cloned from `https://github.com/pravinmishraaws/mini_finance.git` to `D:\DMI\mini_finance`.
- I verified that `index.html`, CSS, JavaScript, and image assets are present and opened the static dashboard locally.
- The repository describes Mini Finance as a static HTML/CSS/JavaScript demo with no backend or database.
- Before making the site public, review the demo account balances, profile details, and transactions to ensure they are fictional or replaced with non-sensitive sample data. Do not publish real financial or personal information.
- For a future deployment, copy only required website files (HTML, CSS, JavaScript, fonts, and images) to the web root; do not expose `.git`, repository metadata, private keys, or unrelated files.

### Local Preview Evidence (Not EC2 Evidence)

![Mini Finance local desktop preview](./screenshots/mini-finance-local-preview.png)

![Mini Finance local mobile preview](./screenshots/mini-finance-local-mobile-preview.png)

These are local browser previews only. They do not prove an EC2, Nginx, or public-IP deployment.

---

## Task 1 — Launch an Ubuntu EC2 Instance

### Goal

Launch an Ubuntu VM in a public subnet with a public IPv4 address.

### Result

Not completed. AWS returned `OptInRequired` to a read-only EC2 request, so the service is not available to this account yet. No instance was launched, no key pair was created or downloaded, and no public IP exists for this assignment. The AWS billing plan could not be verified because Cost Explorer returned `SubscriptionRequiredException`; no EC2 resources were created.

### Evidence

**Screenshot 1 — Running instance, passed status checks, and public IPv4:** Not available; no instance was launched.

---

## Task 2 — Configure the Security Group

### Goal

Allow SSH only from my current IP address and public HTTP traffic to the website.

### Intended rules (not applied)

| Protocol | Port | Source | Purpose |
|---|---:|---|---|
| TCP | 22 | My IP only | SSH administration |
| TCP | 80 | `0.0.0.0/0` | Public HTTP website access |

### Result

Not completed. No security group or inbound rules were created or changed.

### Evidence

**Screenshot 2 — Inbound rules showing SSH restricted to My IP and HTTP open to IPv4:** Not available; no security group was configured.

---

## Task 3 — Connect Using SSH

### Goal

Connect to the Ubuntu instance using the key pair and its public IP.

### Result

Not completed. There is no instance or public IP to connect to. No private key was created, downloaded, or shared.

### Evidence

**Screenshot 3 — Successful SSH session with the Ubuntu prompt:** Not available; no SSH session was made.

---

## Task 4 — Install Nginx and Git

### Goal

Install Nginx and Git on the Ubuntu instance, enable Nginx at boot, and verify a local HTTP response.

### Result

Not completed. No packages were installed and no instance services were changed.

For an approved lab instance, follow the assignment commands and verify the service, versions, and `curl -I http://localhost` result before proceeding.

### Evidence

**Screenshot 4 — Nginx active/enabled, versions, and local HTTP response:** Not available; no instance was configured.

---

## Task 5 — Clone the Mini Finance Website

### Goal

Clone the application on the EC2 instance and inspect its website files.

### Result

The source repository is cloned locally at `D:\DMI\mini_finance` as preparation. This does not complete the EC2 task: the repository has not been cloned to an instance because none was launched.

### Evidence

**Screenshot 5 — Clone and file listing on EC2:** Not available; local preparation is not EC2 evidence.

---

## Task 6 — Copy Website Files to the Nginx Web Root

### Goal

Deploy only the website assets to `/var/www/html/`.

### Result

Not completed. Nothing was copied to an EC2 web root. The assignment's sample `sudo rm -rf /var/www/html/*` is destructive; use it only on a fresh, verified assignment instance after confirming the path and preserving any content that must remain. Do not run it against an existing server.

### Evidence

**Screenshot 6 — Deployed files, ownership, and permissions in `/var/www/html/`:** Not available; no instance was configured.

---

## Task 7 — Verify Nginx and the Hosted Website

### Goal

Verify Nginx locally and open the Mini Finance site using the EC2 public IP.

### Result

Not completed. Nginx has not been configured, and no public IP or website URL is available.

**Public IP URL:** Not available; no EC2 instance was launched.

### Evidence

**Screenshot 7 — Live Mini Finance website with the EC2 public IP in the browser:** Not available; no website was deployed.

---

## Industry Insight

An EC2 website needs more than a running web server: the subnet route, public IPv4 address, security-group rules, Nginx document root, and correct website files must all work together. Limiting SSH to My IP reduces exposure, while HTTP must be public for visitors to reach the site. A local `curl` test helps separate Nginx configuration problems from network-access problems. A public server can incur ongoing costs and should be stopped or removed when no longer needed, while remembering that attached storage or public IPv4 resources may still have charges.

## LinkedIn Requirement

No EC2 deployment has been completed, so I have not published a post claiming that Mini Finance is live. This is a draft for after an approved deployment; replace the placeholders with verified facts before publishing:

> I deployed the Mini Finance static website on an Ubuntu EC2 instance using Nginx as part of my DMI AWS assignment.
>
> I configured SSH access from my IP, allowed HTTP for the website, installed and verified Nginx, and deployed the static site files. I learned how the instance, network rules, SSH, and web-server document root work together.
>
> One challenge I actually encountered was [describe the real issue and how it was resolved].
>
> Live website: http://[verified-EC2-public-IP]
>
> P.S. This post is part of the DevOps Micro Internship (DMI) — Campus — by Pravin Mishra. My graded progress is public: https://dmi.pravinmishra.com/s/HastiKabiri.html
>
> https://dmi.pravinmishra.com/?utm_source=student&utm_medium=ps-linkedin&utm_campaign=campus
>
> #DMIByPravinMishra #AWS #DevOps #CloudComputing

Publish only after the actual site works. Include a genuine screenshot of the live website and tag [Pravin Mishra](https://www.linkedin.com/in/pravin-mishra-aws-trainer/) and [Anjana Muthunayake](https://www.linkedin.com/in/anjana-muthunayake/).

---

## Submission Evidence

| Requirement | Status |
|---|---|
| Screenshot 1 — Running EC2 instance | Pending; no instance |
| Screenshot 2 — Security-group inbound rules | Pending; no rules configured |
| Screenshot 3 — Successful SSH connection | Pending; no instance |
| Screenshot 4 — Nginx and Git verification | Pending; not installed on EC2 |
| Screenshot 5 — Repository files on EC2 | Pending; source is cloned locally only |
| Screenshot 6 — Files in `/var/www/html/` | Pending; no instance |
| Screenshot 7 — Live website at public IP | Pending; no public IP or website |
| Local desktop/mobile website previews | [Desktop](./screenshots/mini-finance-local-preview.png) and [mobile](./screenshots/mini-finance-local-mobile-preview.png); not EC2 evidence |
| Public IP URL | Not available |
| LinkedIn post | Draft only; not published |

## Completion Checklist

- [ ] Ubuntu EC2 instance launched with public IP and passed status checks
- [ ] Security group allows SSH on port 22 from My IP only
- [ ] Security group allows HTTP on port 80 from `0.0.0.0/0`
- [ ] Connected to the instance via SSH
- [ ] Nginx and Git installed and verified on EC2
- [✅] Mini Finance repository cloned locally for preparation
- [✅] Checked AWS account and EC2 service access; account reports ACTIVE, but EC2 returns `OptInRequired` and Cost Explorer is not subscribed (December 15, 2026)
- [ ] Mini Finance repository cloned on EC2
- [ ] Website assets copied to `/var/www/html/`
- [ ] Nginx configuration and service verified on EC2
- [ ] Mini Finance confirmed live at the EC2 public IP
- [ ] Screenshots 1–7 captured from the real AWS instance and website
- [ ] Public IP URL included
- [ ] LinkedIn post published after verified deployment
- [✅] No EC2 resources were launched as part of this work; no paid-plan confirmation was accepted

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
