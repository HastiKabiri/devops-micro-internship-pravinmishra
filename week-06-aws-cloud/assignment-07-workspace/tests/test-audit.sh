#!/usr/bin/env bash

set -euo pipefail

TEST_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
WORKSPACE_DIR="$(cd -- "$TEST_DIR/.." && pwd)"
AUDIT_SCRIPT="$WORKSPACE_DIR/scripts/aws-audit.sh"
MOCK_CLI="$TEST_DIR/mock-aws.sh"
TEMP_DIR="$(mktemp -d)"
trap 'rm -rf -- "$TEMP_DIR"' EXIT

run_case() {
  local mode="$1"
  local expected_status="$2"
  local expected_exit="$3"
  local report="$TEMP_DIR/$mode.txt"
  local actual_exit=0

  if REPORT_PATH="$report" \
    AWS_REGION="ap-southeast-1" \
    AWS_CLI="$MOCK_CLI" \
    AUDIT_MOCK_MODE="$mode" \
    bash "$AUDIT_SCRIPT"; then
    actual_exit=0
  else
    actual_exit=$?
  fi

  [[ "$actual_exit" == "$expected_exit" ]] || {
    printf 'Expected %s to exit %s, got %s\n' "$mode" "$expected_exit" "$actual_exit" >&2
    exit 1
  }
  grep -Fq "Overall status: $expected_status" "$report"
  printf 'PASS test case: %s -> %s (exit %s)\n' "$mode" "$expected_status" "$actual_exit"
}

run_case safe HEALTHY 0
run_case findings FAIL 2
run_case unavailable WARN 1
