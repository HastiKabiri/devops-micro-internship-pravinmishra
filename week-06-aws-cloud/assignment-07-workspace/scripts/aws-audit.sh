#!/usr/bin/env bash

set -uo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="$(cd -- "$SCRIPT_DIR/.." && pwd)"
REPORT_PATH="${REPORT_PATH:-$WORKSPACE_DIR/reports/aws-audit-report.txt}"
FULL_NAME="${FULL_NAME:-Hasti Kabiri}"
AWS_REGION="${AWS_REGION:-ap-southeast-1}"
AWS_CLI="${AWS_CLI:-aws}"

OVERALL="HEALTHY"
AWS_ERROR="AWS API call failed."
AWS_OUTPUT=""

mkdir -p -- "$(dirname -- "$REPORT_PATH")"
{
  printf 'AWS Read-Only Configuration Audit\n'
  printf 'Auditor: %s\n' "$FULL_NAME"
  printf 'Region scope: %s\n' "$AWS_REGION"
  printf 'Generated (UTC): %s\n' "$(date -u '+%Y-%m-%dT%H:%M:%SZ')"
  printf 'Scope note: S3 is global; EC2 and RDS checks cover only the selected region.\n'
  printf 'No AWS resources are modified by this script.\n\n'
} > "$REPORT_PATH"

record() {
  local status="$1"
  local check="$2"
  local detail="$3"

  printf '%-5s | %s | %s\n' "$status" "$check" "$detail" | tee -a "$REPORT_PATH"
  case "$status" in
    FAIL) OVERALL="FAIL" ;;
    WARN)
      if [[ "$OVERALL" == "HEALTHY" ]]; then
        OVERALL="WARN"
      fi
      ;;
  esac
}

run_aws() {
  local output status

  if output="$("$AWS_CLI" "$@" 2>&1)"; then
    AWS_OUTPUT="$output"
    return 0
  else
    status=$?
  fi

  AWS_OUTPUT=""
  case "$output" in
    *"command not found"*|*"No such file or directory"*) AWS_ERROR="AWS CLI is not installed or is not on PATH." ;;
    *NotSignedUp*) AWS_ERROR="The AWS account is not signed up for this service." ;;
    *OptInRequired*) AWS_ERROR="This AWS service requires account opt-in." ;;
    *SubscriptionRequiredException*) AWS_ERROR="The account subscription required for this service is unavailable." ;;
    *NoSuchPublicAccessBlockConfiguration*) AWS_ERROR="Bucket-level Block Public Access is not configured." ;;
    *NoSuchBucketPolicy*) AWS_ERROR="The bucket has no readable bucket policy." ;;
    *AccessDenied*|*UnauthorizedOperation*) AWS_ERROR="AWS denied access to this read-only operation." ;;
    *ExpiredToken*|*InvalidClientTokenId*|*UnrecognizedClientException*) AWS_ERROR="AWS credentials are invalid or expired." ;;
    *) AWS_ERROR="AWS API call failed; details were suppressed to keep the report free of sensitive data." ;;
  esac

  return "$status"
}

check_s3_public_access() {
  local buckets bucket block_config policy_status
  local warnings=() failures=() checked=0

  if ! run_aws s3api list-buckets --region "$AWS_REGION" --query 'Buckets[].Name' --output text; then
    record WARN "S3 public-access controls" "Could not list buckets: $AWS_ERROR"
    return
  fi
  buckets="$AWS_OUTPUT"

  if [[ -z "$buckets" || "$buckets" == "None" ]]; then
    record WARN "S3 public-access controls" "No buckets found; no bucket-level controls could be assessed."
    return
  fi

  while IFS= read -r bucket; do
    [[ -z "$bucket" || "$bucket" == "None" ]] && continue
    checked=$((checked + 1))

    if ! run_aws s3api get-public-access-block --region "$AWS_REGION" --bucket "$bucket" --query 'PublicAccessBlockConfiguration.[BlockPublicAcls,IgnorePublicAcls,BlockPublicPolicy,RestrictPublicBuckets]' --output text; then
      warnings+=("$bucket: $AWS_ERROR")
      continue
    fi
    block_config="$AWS_OUTPUT"

    if [[ "$block_config" == "True"$'\t'"True"$'\t'"True"$'\t'"True" || "$block_config" == "True True True True" ]]; then
      continue
    fi

    if run_aws s3api get-bucket-policy-status --region "$AWS_REGION" --bucket "$bucket" --query 'PolicyStatus.IsPublic' --output text; then
      policy_status="$AWS_OUTPUT"
      if [[ "$policy_status" == "True" ]]; then
        failures+=("$bucket: bucket policy is public")
      else
        warnings+=("$bucket: public-access block is incomplete; public exposure is not ruled out")
      fi
    else
      warnings+=("$bucket: $AWS_ERROR; public exposure is not ruled out")
    fi
  done < <(printf '%s\n' "$buckets" | tr '\t' '\n')

  if (( checked == 0 )); then
    record WARN "S3 public-access controls" "Bucket list returned no assessable names."
  elif (( ${#failures[@]} > 0 )); then
    record FAIL "S3 public-access controls" "$(IFS='; '; printf '%s' "${failures[*]}")"
  elif (( ${#warnings[@]} > 0 )); then
    record WARN "S3 public-access controls" "$(IFS='; '; printf '%s' "${warnings[*]}")"
  else
    record PASS "S3 public-access controls" "All $checked bucket(s) have all four Block Public Access settings enabled."
  fi
}

check_world_open_port() {
  local port="$1"
  local label="$2"
  local group_ids rules
  local matches

  if ! run_aws ec2 describe-security-groups --region "$AWS_REGION" --query 'SecurityGroups[].GroupId' --output text; then
    record WARN "$label open to the internet" "Could not list security groups in $AWS_REGION: $AWS_ERROR"
    return
  fi
  group_ids="$AWS_OUTPUT"

  if [[ -z "$group_ids" || "$group_ids" == "None" ]]; then
    record WARN "$label open to the internet" "No security groups found in $AWS_REGION; check not assessed."
    return
  fi

  if ! run_aws ec2 describe-security-groups --region "$AWS_REGION" --query "SecurityGroups[].[GroupId,GroupName,IpPermissions[?IpProtocol=='-1' || (FromPort<=\`$port\` && ToPort>=\`$port\`)].IpRanges[].CidrIp,IpPermissions[?IpProtocol=='-1' || (FromPort<=\`$port\` && ToPort>=\`$port\`)].Ipv6Ranges[].CidrIpv6]" --output text; then
    record WARN "$label open to the internet" "Could not inspect ingress rules in $AWS_REGION: $AWS_ERROR"
    return
  fi
  rules="$AWS_OUTPUT"

  matches="$(printf '%s\n' "$rules" | grep -E '0\.0\.0\.0/0|::/0' || true)"
  if [[ -n "$matches" ]]; then
    record FAIL "$label open to the internet" "World-accessible CIDR found in $AWS_REGION: $matches"
  else
    record PASS "$label open to the internet" "No 0.0.0.0/0 or ::/0 ingress found for port $port in $AWS_REGION."
  fi
}

check_rds_public_access() {
  local db_ids public_dbs

  if ! run_aws rds describe-db-instances --region "$AWS_REGION" --query 'DBInstances[].DBInstanceIdentifier' --output text; then
    record WARN "RDS public accessibility" "Could not list DB instances in $AWS_REGION: $AWS_ERROR"
    return
  fi
  db_ids="$AWS_OUTPUT"

  if [[ -z "$db_ids" || "$db_ids" == "None" ]]; then
    record WARN "RDS public accessibility" "No DB instances found in $AWS_REGION; check not assessed."
    return
  fi

  if ! run_aws rds describe-db-instances --region "$AWS_REGION" --query 'DBInstances[?PubliclyAccessible==`true`].[DBInstanceIdentifier]' --output text; then
    record WARN "RDS public accessibility" "Could not inspect public-access flags in $AWS_REGION: $AWS_ERROR"
    return
  fi
  public_dbs="$AWS_OUTPUT"

  if [[ -n "${public_dbs:-}" && "$public_dbs" != "None" ]]; then
    record FAIL "RDS public accessibility" "Publicly accessible DB instance(s) found in $AWS_REGION: $public_dbs"
  else
    record PASS "RDS public accessibility" "No publicly accessible DB instances found in $AWS_REGION."
  fi
}

check_ebs_encryption() {
  local volume_ids unencrypted

  if ! run_aws ec2 describe-volumes --region "$AWS_REGION" --query 'Volumes[].VolumeId' --output text; then
    record WARN "EBS volume encryption" "Could not list EBS volumes in $AWS_REGION: $AWS_ERROR"
    return
  fi
  volume_ids="$AWS_OUTPUT"

  if [[ -z "$volume_ids" || "$volume_ids" == "None" ]]; then
    record WARN "EBS volume encryption" "No EBS volumes found in $AWS_REGION; check not assessed."
    return
  fi

  if ! run_aws ec2 describe-volumes --region "$AWS_REGION" --query 'Volumes[?Encrypted==`false`].[VolumeId]' --output text; then
    record WARN "EBS volume encryption" "Could not inspect encryption flags in $AWS_REGION: $AWS_ERROR"
    return
  fi
  unencrypted="$AWS_OUTPUT"

  if [[ -n "$unencrypted" && "$unencrypted" != "None" ]]; then
    record FAIL "EBS volume encryption" "Unencrypted volume(s) found in $AWS_REGION: $unencrypted"
  else
    record PASS "EBS volume encryption" "All EBS volumes in $AWS_REGION are encrypted."
  fi
}

CHECKS=(
  check_s3_public_access
  check_ssh_open_to_world
  check_mysql_open_to_world
  check_rds_public_access
  check_ebs_encryption
)

check_ssh_open_to_world() {
  check_world_open_port 22 "SSH"
}

check_mysql_open_to_world() {
  check_world_open_port 3306 "MySQL"
}

for check in "${CHECKS[@]}"; do
  "$check"
done

printf '\nOverall status: %s\n' "$OVERALL" | tee -a "$REPORT_PATH"
printf 'Report: %s\n' "$REPORT_PATH"

case "$OVERALL" in
  HEALTHY) exit 0 ;;
  WARN) exit 1 ;;
  FAIL) exit 2 ;;
esac
