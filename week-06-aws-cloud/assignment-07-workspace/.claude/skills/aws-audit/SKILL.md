---
name: aws-audit
description: Run the local read-only AWS configuration audit, explain only evidence in its report, and recommend (never execute) human-reviewed remediation.
allowed-tools: Bash(scripts/aws-audit.sh), Read, Grep
disable-model-invocation: true
---

# AWS Audit Skill

When `/aws-audit` is invoked:

1. Run `scripts/aws-audit.sh` and inspect `reports/aws-audit-report.txt`.
2. Explain each PASS, WARN, or FAIL using only the report's evidence.
3. Treat WARN as unknown/not assessed, not as a clean result. State the region scope and call out missing resources or unavailable services.
4. For a finding, describe the risk and provide a suggested remediation command for the human to review and run separately.
5. Never execute, approve, or simulate a remediation. Never call AWS directly.
6. Do not request or repeat credentials, account IDs, payment data, private keys, passwords, or secret environment values.
