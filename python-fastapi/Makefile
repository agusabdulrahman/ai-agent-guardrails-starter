.PHONY: verify lint format test

lint:
	ruff check .
	lint-imports

format:
	ruff format --check .

test:
	pytest

verify: lint format test
