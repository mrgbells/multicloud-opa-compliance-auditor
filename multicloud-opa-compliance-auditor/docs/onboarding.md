# Onboarding: scaling this gate across thousands of repos

## Baseline model
- Central policy repo (this repo)
- Consumed as a git submodule or copied into each infra repo
- CI job runs:
  - terraform plan → terraform show -json → conftest test

## Recommended operating model
1) Create a policy version tag (e.g., v1.0.0)
2) Each infra repo pins a version
3) Policy updates ship via PRs with changelog + migration notes
4) Exceptions handled via waiver files (time-bound)

## Guardrails
- Keep policies modular: one file per control area per cloud
- Prefer deny messages that include “what + where + how to fix”
- Track false positives with an issue template and add fixtures for new edge cases

## Safe rollout pattern
- Start in "report-only" mode (collect deny output)
- Move to "warn on PR" (non-blocking)
- Move to "block on PR" after teams adapt

## CI performance tips
- Cache terraform providers if generating plan in CI
- Run conftest only on changed plan files for large monorepos
