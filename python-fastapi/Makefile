.PHONY: verify guardrails lint format-check typecheck test

guardrails:
	bash scripts/check-suppressions.sh

lint:
	ruff check .
	lint-imports

format-check:
	ruff format --check .

typecheck:
	mypy .

test:
	pytest

# Single verification gate. Order: fastest-failing checks first.
verify: guardrails format-check lint typecheck test
