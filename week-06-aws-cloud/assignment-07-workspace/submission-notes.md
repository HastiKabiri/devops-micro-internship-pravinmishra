# Assignment 7 — Work Notes

## Task 1 — Resource inventory

The script did not confirm any resources. S3 returned `NotSignedUp`; EC2, RDS, and EBS returned `OptInRequired` in `ap-southeast-1`. A resource inventory is a prerequisite because the audit needs real targets; failed service calls are recorded as WARN, not as proof that the configuration is safe.

## Task 2 — Safety rules

Claude must not run `revoke-security-group-ingress`: even an apparently correct change can remove access needed by a legitimate service or administrator. The person responsible for the account must confirm the rule, its owner, and the impact before changing it. The rule that prevents unsupported findings is to report only evidence returned by the audit, and to label unavailable checks as WARN/not assessed.

## Task 3 — Read-only audit plan

The Gather phase is collecting configuration through AWS read operations. The planned five checks are:

1. List S3 buckets, then inspect each bucket's Block Public Access settings. Only inspect a bucket policy when the block settings are incomplete.
2. List EC2 security groups and check whether any ingress range covering TCP 22 includes `0.0.0.0/0` or `::/0`.
3. Check TCP 3306 in the same security-group ingress listing for those world-open ranges.
4. List RDS DB instances and inspect `PubliclyAccessible`.
5. List EBS volumes and inspect `Encrypted`.

The commands use only AWS `list`, `get`, and `describe` operations. AWS API errors and empty resource inventories result in WARN, so the script cannot silently call an unassessed service a PASS.

## Task 4 — Script

`scripts/aws-audit.sh` stores the five check function names in the `CHECKS` array and loops over that array to run each check. AWS CLI queries select the specific fields needed and `--output text` keeps the shell handling narrow and readable rather than parsing a full JSON response. The script exits `0` for HEALTHY, `1` for WARN (incomplete assessment), and `2` for FAIL (a reported misconfiguration).

## Task 5 — Baseline

The generated report is `reports/aws-audit-report.txt`. The baseline status is WARN for all five checks because S3 is not signed up and the EC2, RDS, and EBS service calls return `OptInRequired`. These are unassessed checks, not passes.

## Task 6 — Skill

The skill has Bash access only to the audit script and has Read/Grep access for the report. It has no Write tool and is instructed never to call AWS directly or execute remediation. Bash gathers and classifies configuration; the AI explains the evidence, its risk, and an optional human-reviewed remediation. Risk context is useful because a PASS/FAIL label alone does not explain potential impact or prioritization.

## Task 7 — Remediation and reverification

No finding should be deliberately introduced or fixed unless a real account finding is returned and the account owner approves the change. If no real finding can be assessed, Task 7 remains blocked: do not open a security group merely to generate a screenshot. The script is Gather; the AI's explanation is Interpret; an authorized human performs any approved remediation; the script then verifies it.

## Evidence boundary

The local script, safety instructions, skill file, and report are preparation artifacts. They are not screenshots of Claude Code, proof of a real AWS baseline, or proof of a remediation. LinkedIn content and posting are intentionally omitted for the user to handle.
