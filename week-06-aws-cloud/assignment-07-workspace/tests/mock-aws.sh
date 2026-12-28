#!/usr/bin/env bash

set -u

mode="${AUDIT_MOCK_MODE:-safe}"
service="$1"
operation="$2"
arguments="$*"

if [[ "$mode" == "unavailable" ]]; then
  if [[ "$service" == "s3api" ]]; then
    printf 'An error occurred (NotSignedUp): service is unavailable\n' >&2
  else
    printf 'An error occurred (OptInRequired): service is unavailable\n' >&2
  fi
  exit 1
fi

case "$service:$operation" in
  s3api:list-buckets)
    printf 'portfolio-bucket\n'
    ;;
  s3api:get-public-access-block)
    if [[ "$mode" == "safe" ]]; then
      printf 'True\tTrue\tTrue\tTrue\n'
    else
      printf 'False\tFalse\tFalse\tFalse\n'
    fi
    ;;
  s3api:get-bucket-policy-status)
    printf '%s\n' "$([[ "$mode" == "safe" ]] && printf False || printf True)"
    ;;
  ec2:describe-security-groups)
    if [[ "$arguments" == *"SecurityGroups[].GroupId"* ]]; then
      printf 'sg-test\n'
    elif [[ "$mode" == "safe" ]]; then
      printf 'sg-test\tdefault\n'
    else
      [[ "$arguments" == *"IpProtocol=='-1'"* ]] || exit 3
      printf 'sg-test\tdefault\t0.0.0.0/0\n'
    fi
    ;;
  rds:describe-db-instances)
    if [[ "$arguments" == *"PubliclyAccessible"* ]]; then
      [[ "$mode" == "safe" ]] && printf 'None\n' || printf 'epicbook-db\n'
    else
      printf 'epicbook-db\n'
    fi
    ;;
  ec2:describe-volumes)
    if [[ "$arguments" == *"Encrypted"* ]]; then
      [[ "$mode" == "safe" ]] && printf 'None\n' || printf 'vol-test\n'
    else
      printf 'vol-test\n'
    fi
    ;;
  *)
    printf 'Unexpected read-only mock request: %s\n' "$arguments" >&2
    exit 4
    ;;
esac
