# Decision log

## Why Terraform plan JSON (not raw HCL)
- Plan JSON represents post-interpolation intent: modules expanded, variables applied
- Policy checks become more stable across refactors
- Great for CI gates: evaluate what will change, not what is written

## Why Conftest
- Simple CLI + good CI ergonomics
- Runs OPA/Rego policies against arbitrary JSON
- Standard “deny” output is easy to parse and enforce

## Why helper libs
- CIDR logic and port parsing are reused across clouds
- Normalization reduces duplication and policy drift
- Easier to add new controls without re-implementing common parsing

## Why commit plan.json fixtures
- CI can run offline and deterministically without cloud credentials
- Educational: fixtures show how policy logic maps to the plan schema
- Real teams can regenerate plans in CI and evaluate them with the same policy suite
