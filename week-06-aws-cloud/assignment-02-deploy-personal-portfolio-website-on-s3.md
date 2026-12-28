# Assignment 2 — Deploy Personal Portfolio Website on S3

Part of the DevOps Micro Internship (DMI) Cohort 3 with Agentic AI

---

## Assignment Overview

**Objective:** Deploy a personalized static portfolio using Amazon S3 Static Website Hosting, then verify the public website endpoint and a small redeployment update.

**Official DMI repository:** [devops-micro-internship-pravinmishra](https://github.com/pravinmishraaws/devops-micro-internship-pravinmishra)

**Official portfolio template:** [Pravin-Mishra-Portfolio-Template](https://github.com/pravinmishraaws/Pravin-Mishra-Portfolio-Template)

The assignment asks students to fork and clone the DMI repository, work in `week-06-aws-cloud`, and commit and push the completed file to their fork. The AWS deployment and its evidence remain pending as documented below; this file does not claim those steps are complete.

## Purpose

This assignment practices hosting a static website using Amazon S3. The template and personalized site are available locally, but the AWS deployment is not complete. On December 28, 2026, CLI authentication was renewed for the AWS account; the account information API reported the account state as **ACTIVE**. However, an authenticated S3 bucket-list request returned `NotSignedUp: Your account is not signed up for the S3 service`. AWS signup subsequently reported a problem with the payment information and instructed the account owner to update the payment method before continuing. The user did not authorize paid or pay-as-you-go activation. The AWS billing plan and payment status therefore remain unresolved. The Free Tier dashboard's zero service offers in use does not establish that S3 hosting would be free or guarantee no charges. No S3 bucket, public-access setting, or website upload has been created. A read-only check from the current local execution environment could not authenticate, so it did not recheck S3 status.

## Task 1 — Download the Website Template Locally

### Goal

Have the portfolio template on the computer and confirm that `index.html` is present.

### Result

The official template repository is already cloned at `D:\DMI\Pravin-Mishra-Portfolio-Template`. I verified that it contains `index.html`, `style.css`, and an `images` folder, and that its Git remote points to the DMI portfolio-template repository. I left that original checkout unchanged.

The supplied template is Pravin Mishra's portfolio, and its footer still contains the `By YOUR NAME` placeholder. Rather than publish someone else's bio and contact details, I prepared a separate personalized static portfolio at `D:\DMI\hasti-portfolio-site`. It uses profile details already in my DMI README and links to my public LinkedIn and GitHub profiles.

The personalized site includes `index.html`, `style.css`, and `error.html`. The template checkout itself does not include `error.html`.

### Evidence

**Screenshot 1 — Personalized portfolio local preview:** The template checkout was verified locally, and the personalized local homepage was rendered at 1440px wide. This screenshot shows the website preview; it does not show the template folder or `index.html` in a file browser.

![Personalized portfolio preview](./screenshots/portfolio-local-preview.png)

This is a local preview only; it is not an S3 deployment.

---

## Task 2 — Create an S3 Bucket for Website Hosting

### Goal

Create a globally unique bucket in the intended AWS region.

### Result

Not completed. The AWS account information API reports **ACTIVE**, but AWS returned `NotSignedUp` when the authenticated CLI attempted to list S3 buckets. An attempt to read Cost Explorer also returned `SubscriptionRequiredException`, so the current bill and billing plan could not be checked through the CLI. S3 is not currently available for this account, and the previously displayed signup screen said selecting **Confirm** enrolls the account in a paid plan. No bucket name was reserved, and no S3 resources or permissions were changed. S3 deployment can continue after the AWS signup/billing setup is completed and the account's billing plan is confirmed.

Before creating a bucket, confirm in AWS that the account is active on the intended plan and review current S3 pricing. A bucket name must be globally unique; do not assume an example name is available. Bucket creation by itself is not a spending limit, and later storage, requests, or data transfer may incur charges.

### Evidence

**Screenshot 2 — Created bucket and region:** Not available; bucket creation is pending.

---

## Task 3 — Upload Website Files to the Bucket

### Goal

Upload the website contents so that `index.html` is at the bucket root.

### Result

Not completed because no bucket has been created. When proceeding, upload the contents of the personalized template folder—not an extra enclosing folder—and confirm that `index.html`, the stylesheet, and required images are at the expected paths. Do not upload credentials, private keys, personal documents, or other private files.

### Evidence

**Screenshot 3 — Bucket Objects view with root-level `index.html`:** Not available; upload is pending.

---

## Task 4 — Enable Static Website Hosting

### Goal

Configure S3 Static Website Hosting with `index.html` as the index document and `error.html` as the error document.

### Result

Not completed. Static website hosting has not been enabled and no website endpoint exists yet. The personalized site has an `error.html` file ready, but it has not been uploaded. Before enabling hosting, confirm that the bucket contains the intended site files and that the AWS account can be used without upgrading to a paid plan.

### Evidence

**Screenshot 4 — Hosting settings and website endpoint:** Not available; hosting is pending.

---

## Task 5 — Make the Website Public

### Goal

Allow anonymous read access to the site objects for this assignment.

### Result

Not completed. Block Public Access settings were not changed and no bucket policy was applied. Public read access means anyone with the endpoint can request objects covered by the policy. Use this only for a dedicated bucket containing public website assets; never put secrets or private information in it. A public-read policy does not stop AWS charges.

If the deployment is later approved and the bucket is intentionally public, replace `<YOUR_BUCKET_NAME>` and apply only to that bucket:

```json
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "PublicReadGetObject",
      "Effect": "Allow",
      "Principal": "*",
      "Action": "s3:GetObject",
      "Resource": "arn:aws:s3:::<YOUR_BUCKET_NAME>/*"
    }
  ]
}
```

### Evidence

**Screenshot 5 — Saved bucket policy:** Not available; no policy was applied.

---

## Task 6 — Verify the Website Works

### Goal

Open the S3 website endpoint and check that the homepage, styling, and images load.

### Result

Not completed. There is no live S3 endpoint to test. No endpoint URL is claimed in this submission.

### Evidence

**Screenshot 6 — Live site with the S3 website endpoint visible:** Not available; deployment is pending.

**Live S3 Website Endpoint URL:** Not available; no bucket has been created.

---

## Task 7 — Update One Small Detail and Re-Upload

### Goal

Make a visible change, upload the changed file, and verify that it appears on the live site.

### Result

The local portfolio has a personalized hero tagline, and I verified the page in a browser. The S3 upload and live before/after check are not complete, so this assignment task remains pending.

### Evidence

**Screenshot 7 — Updated live text:** Not available; redeployment is pending.

---

## Industry Insight

An S3 static website endpoint serves static files; it does not run server-side application code. The home page must be in the configured root location, and the website-hosting endpoint is different from an S3 object URL. A bucket policy granting `s3:GetObject` to everyone makes the covered objects publicly readable, so it should be limited to a dedicated bucket containing only intended public assets. In production, teams often keep the bucket private and serve the site through CloudFront with Origin Access Control. A budget alert is only a notification, not a spending cap.

## LinkedIn Requirement

No deployment has been completed, so I have not published a post claiming that the site is live. Use this draft only after the actual deployment and update all bracketed fields with verified details:

> I deployed a personalized static portfolio website using Amazon S3 Static Website Hosting as part of my DMI AWS assignment.
>
> I uploaded the site files with `index.html` at the bucket root, configured the index and error documents, and tested the live website endpoint. I learned that S3 website hosting needs the correct root-file layout and that public-read bucket policies make the selected objects available to anyone.
>
> One challenge I faced was [describe a challenge you actually encountered and how you fixed it]. I also updated [the file/detail you actually changed], uploaded it again, and verified the change on the live site.
>
> Live S3 website: [paste the verified endpoint]
>
> P.S. This post is part of the DevOps Micro Internship (DMI) — Campus — by Pravin Mishra. My graded progress is public: https://dmi.pravinmishra.com/s/HastiKabiri.html
>
> https://dmi.pravinmishra.com/?utm_source=student&utm_medium=ps-linkedin&utm_campaign=campus
>
> #DMIByPravinMishra #AWS #CloudComputing #DevOps

When publishing, tag [Pravin Mishra](https://www.linkedin.com/in/pravin-mishra-aws-trainer/) and [Anjana Muthunayake](https://www.linkedin.com/in/anjana-muthunayake/), as required for the Campus track. Include a screenshot of the real live site. Do not publish this draft with placeholders or before verifying the deployment.

---

## Submission Evidence

| Requirement | Status |
|---|---|
| Screenshot 1 — Personalized local portfolio preview | [Desktop preview screenshot captured](./screenshots/portfolio-local-preview.png) |
| Template folder showing `index.html` | Pending; no folder screenshot is included |
| Personalized local portfolio preview | Verified in browser at `D:\DMI\hasti-portfolio-site\index.html`; not live |
| Local mobile layout | [390px preview screenshot captured](./screenshots/portfolio-local-mobile-preview.png); no horizontal overflow observed |
| Screenshot 2 — Created S3 bucket and region | Pending; no bucket created |
| Screenshot 3 — Root-level `index.html` in S3 | Pending; no upload |
| Screenshot 4 — Static website hosting and endpoint | Pending; not enabled |
| Screenshot 5 — Public-read bucket policy | Pending; not applied |
| Screenshot 6 — Live website at S3 endpoint | Pending; no live endpoint |
| Screenshot 7 — Updated website detail | Pending |
| Live S3 Website Endpoint URL | Not available |
| LinkedIn post | Draft only; not published |

## Completion Checklist

- [✅] Official portfolio template is present locally and `index.html` was verified
- [✅] Screenshot 1 captured showing the personalized local portfolio preview
- [✅] Personalized local portfolio prepared with my profile details; original instructor template left unchanged
- [✅] Local `error.html` created for website hosting
- [✅] Did not confirm the paid-plan signup prompt; no upgrade was made
- [ ] S3 account plan and billing status confirmed before deploying
- [ ] Globally unique S3 bucket created in the selected region
- [ ] Website files uploaded with `index.html` at the bucket root
- [ ] Static website hosting enabled with `index.html` and `error.html`
- [ ] Public access deliberately configured for a dedicated website bucket
- [ ] Public-read bucket policy saved with the correct bucket name
- [ ] Website endpoint opened and homepage, CSS, and images verified
- [ ] Screenshots 2–6 captured without exposing sensitive information
- [✅] Local portfolio preview checked at desktop and mobile widths; no horizontal overflow at 390px
- [ ] Small update re-uploaded and verified (Screenshot 7)
- [ ] Verified S3 website endpoint included in this assignment
- [ ] LinkedIn post published only after deployment is verified
- [✅] No S3 bucket or public-access policy was created as part of this work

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
