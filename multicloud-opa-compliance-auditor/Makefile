SHELL := /bin/bash

.PHONY: test test-good test-bad fmt

test:
	./scripts/conftest.sh

test-good:
	conftest test -p policies/rego -d policies/lib fixtures/**/good/**/plan.json fixtures/arm/good/*.json

test-bad:
	conftest test -p policies/rego -d policies/lib fixtures/**/bad/**/plan.json fixtures/arm/bad/*.json

fmt:
	@command -v opa >/dev/null 2>&1 || { echo "opa not found. Install OPA to format Rego."; exit 1; }
	opa fmt -w policies/lib policies/rego tests
