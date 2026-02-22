#!/usr/bin/env bash
set -euo pipefail

# Generates terraform plan JSON for a given fixture folder that contains main.tf
# Usage:
#   ./scripts/gen_plan.sh fixtures/terraform/aws/good/s3_private

FIXTURE_DIR="${1:-}"
if [[ -z "$FIXTURE_DIR" ]]; then
  echo "Usage: ./scripts/gen_plan.sh <fixture_dir>"
  exit 1
fi

if ! command -v terraform >/dev/null 2>&1; then
  echo "terraform not found in PATH."
  exit 1
fi

pushd "$FIXTURE_DIR" >/dev/null

terraform init -input=false -upgrade=false
terraform fmt

# plan without refresh to reduce auth needs; may still require provider config
terraform plan -refresh=false -input=false -out=tfplan

terraform show -json tfplan > plan.json

rm -f tfplan

popd >/dev/null
echo "Wrote: $FIXTURE_DIR/plan.json"
