# Guardrails Setup Prompt for an Existing Repo

Copy-paste the prompt below into your AI coding agent (Claude Code CLI, Copilot CLI, OpenCode, etc.) at the root of an existing project.

```text
Audit this repository and set up an AI-agent-friendly working environment (deterministic guardrails & verification) without changing any existing behavior or business logic.

Work through these steps in order:

1. Identify the tech stack, the current folder structure, the linters/type-checkers already installed, and the test/build commands.

2. Apply or tighten the lint & type-check configuration for the stack:
   - Python/FastAPI: use Ruff in `pyproject.toml` (enable E, F, I, B, UP, ANN, T20, BLE, ASYNC, PGH004, RUF100), mypy `strict = true`, and create `.importlinter` if the code is already split into api/services/repositories.
   - Next.js/TypeScript: tighten `eslint.config.mjs` (ban `any`, `@ts-ignore`, unused `eslint-disable`, `no-warning-comments` for hack/workaround, and `no-restricted-imports` to keep server/admin modules out of Client Components).
   - Vite/TypeScript: use oxlint with `.oxlintrc.json` (ESLint's `typescript-eslint` does not support TypeScript 7 yet) and enable the same bans, plus the `react` hooks rules and a `no-restricted-imports`/`no-restricted-properties` browser boundary for `src/`), and add a `vitest.config.ts` that merges `vite.config.ts`.
   - Node.js/TypeScript: oxlint with `.oxlintrc.json` (same bans, plus `no-console`, `process.env` only in `src/config/`, and `no-restricted-imports` overrides that enforce routes -> services -> repositories), a strict `tsconfig.json`, and Vitest.
   - Flutter/Dart: tighten `analysis_options.yaml` (`strict-casts`, `strict-inference`, `strict-raw-types`, errors for `avoid_print` & `use_build_context_synchronously`, plus the rules `always_declare_return_types`, `prefer_const_constructors`, `cancel_subscriptions`).

3. Important rules when fixing lint errors that show up in existing code:
   - Do not add `eslint-disable`, `oxlint-disable`, `# noqa`, `@ts-ignore`, or `// ignore:` comments to silence errors.
   - If existing code has too many errors, create a temporary baseline/list of legacy files to clean up gradually, or fix only the files that are safe to fix without changing behavior.
   - Use clear error messages that point directly to the replacement pattern/helper.

4. Create a `FEATURE_MAP.md` at the root that maps the app's main features from the user's point of view. For each feature write: location (route/screen), how to try it, expected result, and a marker (`data-testid`/`Key`/selector). Include how to run the app and the critical flows that must never break.

5. Copy `scripts/check-suppressions.sh` (rejects new suppression comments; existing code is not checked) and add a single verification command (`make verify`, a `verify` script in `package.json`, or `verify.sh`) that runs, in order: suppression check + format check + lint + type check + tests.

6. Create `AGENTS.md` (and/or `CLAUDE.md`) at the root containing the definition of "done" (verify is green + runtime verification via `FEATURE_MAP.md`), the ban on silencing errors or loosening guardrail configuration, and this project's architecture boundaries.

7. Add a CI workflow (`.github/workflows/verify.yml`) that runs the verification command on every pull request, a `.github/pull_request_template.md` containing the verification-artifact checklist, and a `.github/CODEOWNERS` that requires human review for every change to guardrail configuration files.

8. Finally, run the verification command and show a summary of what changed, a list of anti-patterns found in existing code (without changing behavior), and recommendations for the next incremental refactors.
```
