# Multi-Cloud Policy-as-Code Compliance Auditor (OPA + Conftest + Terraform)

Mission: enforce a scalable “security gate” that blocks unsafe infra changes across AWS + Azure + GCP by auditing:
- Terraform plan JSON (`terraform show -json tfplan`)
- Azure ARM templates (raw JSON)

This repo is built to be:
- Solo-friendly (fixtures included, runs offline)
- CI-ready (GitHub Actions workflow included)
- Modular (policies per control + cloud, shared helper libs)

---

## Architecture overview

### Inputs
1) **Terraform plan JSON** (preferred):
- Normalized, post-interpolation view of what Terraform intends to change
- Reduces false reads from variables/modules that are unclear in raw HCL
- Enables policy evaluation on a stable-ish structure (`resource_changes`)

2) **Azure ARM templates**:
- Native JSON for Azure deployments
- Easier to lint without provider auth

### Enforcement flow
- Developers change IaC → PR opened
- CI runs `conftest test` on:
  - `fixtures/**/plan.json` (Terraform plan JSON)
  - `fixtures/arm/**/*.json` (ARM templates)
- Rego policies produce **deny messages** when violations are found
- CI fails on any deny output

---

## Prerequisites

Local:
- `bash` (macOS/Linux) or PowerShell (Windows)
- `conftest` (recommended) OR use the CI script to download it
- Optional: `opa` for running unit tests directly
- Optional: `terraform` if you want to regenerate plan JSON from the `main.tf` fixtures

CI:
- none, workflow downloads Conftest

---

## Quick start (local)

### 1) Run the full policy suite across all fixtures
```bash
./scripts/conftest.sh
```

Expected:
- The script runs tests against both Terraform plan JSON and ARM templates
- You will see **failures** from `bad/` fixtures (expected)
- You will see **passes** from `good/` fixtures

### 2) Run only “good” fixtures
```bash
conftest test -p policies/rego -d policies/lib fixtures/**/good/**/plan.json fixtures/arm/good/*.json
```

Expected:
- exit code 0
- no deny messages

### 3) Run only “bad” fixtures (to see deny output)
```bash
conftest test -p policies/rego -d policies/lib fixtures/**/bad/**/plan.json fixtures/arm/bad/*.json
```

Expected:
- exit code non-zero
- deny messages include resource, offending field, recommended fix snippet

---

## CI flow (GitHub Actions)

Workflow: `.github/workflows/ci.yml`
Steps:
1) Checkout
2) Download Conftest
3) Check formatting:
   - `opa fmt` on Rego
   - `terraform fmt -check` on fixtures (best-effort)
4) Run conftest tests across fixtures

---

## How to add new policies

1) Add shared helpers (only if needed):
- `policies/lib/*.rego`

2) Add a new policy file:
- `policies/rego/<cloud>/<control>.rego`

3) Include:
- clear deny messages
- metadata tags: `control_id`, `cloud`, `category`, `severity`
- references to exact resource address/name and the failing field

4) Add fixtures:
- `fixtures/terraform/<cloud>/{bad,good}/...`
- or `fixtures/arm/{bad,good}/...`

5) Run:
```bash
./scripts/conftest.sh
```

---

## Troubleshooting

### Terraform plan JSON schema differences
- Policies rely on `resource_changes[*].change.after`
- Some Terraform versions may include `planned_values` differences
- This repo uses fixtures shaped around common plan output

Fix:
- Keep policies centered on `resource_changes` where possible
- Use helpers in `policies/lib/tfplan.rego`

### Unknown/computed values
- Plan JSON can contain unknown values
- Fixtures avoid unknowns for clarity

Fix:
- In real deployments, treat unknowns as “review required” or allow with guardrails

### IPv6 exposure
- Many rules forget `::/0`

Fix:
- Shared helper `cidr.is_world_open()` checks both `0.0.0.0/0` and `::/0`

---

## License
MIT (see LICENSE)
