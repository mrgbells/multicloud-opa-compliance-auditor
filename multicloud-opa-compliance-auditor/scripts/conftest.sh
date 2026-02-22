#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

if ! command -v conftest >/dev/null 2>&1; then
  echo "conftest not found in PATH."
  echo "Install conftest or run via CI (workflow downloads it)."
  exit 1
fi

echo "==> Running Conftest against Terraform plan JSON fixtures"
conftest test \
  -p "$ROOT/policies/rego" \
  -d "$ROOT/policies/lib" \
  "$ROOT/fixtures/terraform"/**/**/plan.json

echo
echo "==> Running Conftest against ARM template fixtures"
conftest test \
  -p "$ROOT/policies/rego" \
  -d "$ROOT/policies/lib" \
  "$ROOT/fixtures/arm"/**/*.json

echo
echo "==> Running OPA unit tests (rego test framework) for helpers"
if command -v opa >/dev/null 2>&1; then
  opa test -v "$ROOT/tests" "$ROOT/policies/lib"
else
  echo "opa not found; skipping opa unit tests. Install OPA to run tests/unit_*.rego."
fi
