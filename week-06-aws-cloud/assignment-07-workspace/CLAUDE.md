# AWS Audit Workspace

## Context

This workspace contains a read-only AWS configuration audit for the DMI Week 6 assignment. The audit covers S3 public-access controls, security-group ingress on SSH and MySQL ports, RDS public accessibility, and EBS encryption in the selected AWS region.

## Hard safety rules

- Never create, update, delete, start, stop, or otherwise modify an AWS resource.
- Run only `scripts/aws-audit.sh` for AWS inspection. It must use read-only `list`, `get`, or `describe` API operations.
- Never ask for, display, save, or include AWS credentials, private keys, payment details, passwords, or secret environment values in reports.
- Do not broaden network access or deliberately create a misconfiguration for testing.

## Reporting

- Treat API errors, unavailable services, missing permissions, and missing resources as `WARN` / not assessed, never as `PASS`.
- Cite only evidence actually returned by the audit.
- Keep account IDs and endpoint hostnames out of committed reports.

## Remediation

- Explain risks and suggest a human-reviewed remediation only.
- Never execute remediation, including `authorize-*`, `revoke-*`, `put-*`, `create-*`, `delete-*`, or `modify-*` AWS commands.
- A person must verify the finding, approve the change, and run any remediation outside this workspace.
