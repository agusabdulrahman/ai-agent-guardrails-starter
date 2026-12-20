# Working Rules for AI Coding Agents

> Copy to the project root as `AGENTS.md` (and/or `CLAUDE.md`). Agents read this file at the start of every session.

## Definition of "Done"

Work is **not done** until all of the following are true:

1. The single verification command is **green**:
   - Python/FastAPI: `make verify`
   - Next.js/TS: `npm run verify`
   - Vite/TS: `npm run verify`
   - Node.js/TS: `npm run verify`
   - Flutter/Dart: `./verify.sh`
2. User-visible changes have been tried in the running app, following the flows in `FEATURE_MAP.md`.
3. The final summary includes the artifacts listed in `PR_CHECKLIST.md` (`verify` output, runtime logs/screenshots, flow diagrams when needed).

Never claim work is done, working, or "should work now" without completing the steps above.

## Forbidden

- Silencing errors with `# noqa`, `# type: ignore`, `eslint-disable`, `oxlint-disable`, `@ts-ignore`, `@ts-nocheck`, or `// ignore:`. Fix the root cause. (`scripts/check-suppressions.sh` fails `verify`.)
- Loosening guardrail configuration to make `verify` pass: `pyproject.toml` (ruff/mypy sections), `.importlinter`, `eslint.config.mjs`, `.oxlintrc.json`, `tsconfig.json`, `vite.config.ts`/`vitest.config.ts`, `analysis_options.yaml`, `Makefile`/`verify.sh`, `scripts/`, and CI workflows. Changes to these files need human approval (enforced by `.github/CODEOWNERS`).
- Deleting, skipping, or weakening failing tests.
- Writing long comments that justify a *workaround*. If a clean solution is not possible, stop and explain the problem.

## Architecture Boundaries

- Python: `api` → `services` → `repositories` (one direction, checked by `lint-imports`).
- Next.js: server/admin modules are imported only from Server Actions (`actions/`) or Route Handlers (`app/api/`).
- Vite: `src/` runs in the browser: no Node APIs, no `**/server/**` imports, no `process.env` (use `import.meta.env.VITE_*`).
- Node.js: `routes` → `services` → `repositories` (one direction, checked by oxlint); `process.env` is read only in `src/config/`.
- Adjust this section to match your project structure.

## When Stuck

After two failed attempts at fixing the same error, stop. Report the error, what you tried, and your best guess at the cause, then ask for direction.
