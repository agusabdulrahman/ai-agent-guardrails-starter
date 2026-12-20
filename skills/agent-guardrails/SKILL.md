---
name: agent-guardrails
description: Install the AI Agent Guardrails Starter into the current project (Python/FastAPI, Next.js/TypeScript, Vite/TypeScript with Vitest, Node.js/TypeScript or Flutter/Dart) by copying its template files verbatim, never generating them. Use when the user asks to add or set up guardrails, a single verify command, strict lint/type-check config, check-suppressions, AGENTS.md, FEATURE_MAP.md, CODEOWNERS or a verify CI workflow for a project.
---

# Install AI Agent Guardrails

This skill puts the starter's guardrails into the user's project. The starter repo is two
folders above this file (`../../` from this skill's base directory); call it `STARTER`.

## The one rule: copy, never generate

The guardrails are only worth something because they are exactly the same in every project.

- Put template files in place **only** with `STARTER/scripts/install-guardrails.sh`. Never
  write a template file yourself with an edit or write tool, and never "rewrite it to fit".
- The script never overwrites an existing file. A file it reports as `CONFLICT` is merged by
  hand: copy the template's settings in **verbatim** and keep the project's own extra settings.
  Where the project's setting is stricter than the template's, keep the stricter one.
- After copying, only these edits to the copies are allowed:
  - `.github/CODEOWNERS`: replace `@repo-owner` with the owner the user names.
  - `.importlinter`: set `root_package` and the layer module paths to the project's package.
  - `FEATURE_MAP.md`: fill in the project's features (step 6).
  - `AGENTS.md`: fill in the "Architecture Boundaries" section for this project.
  - `tsconfig.node.json` (Vite): add `vitest.config.ts` to `include`.
  - CI workflow: the runtime version (Python/Node/Flutter) and the working directory, only if
    the project needs a different one.
- **Never loosen a rule** to make `verify` pass: no removed lint rules, no lowered strictness,
  no `noqa`/`eslint-disable`/`oxlint-disable`/`@ts-ignore`/`// ignore:`. Fix the code or use a baseline (step 5).

## Steps

1. **Detect the stack** at the project root (in a monorepo, per app folder):
   - `pyproject.toml` / `requirements.txt` with FastAPI → `python-fastapi`
   - `package.json` with `next` → `nextjs-ts`
   - `package.json` with `vite` (and no `next`) → `vite-ts`
   - `package.json` for a Node.js backend (e.g. `express`, `fastify`, `hono`, `koa`), no `next`/`vite` → `node-ts`
   - `pubspec.yaml` with `flutter` → `flutter-dart`
   - Anything else: tell the user this starter has no template for it and stop.
   If it is unclear, ask the user which stack and which folder.

2. **Audit before touching anything.** Is the project a git repo with a clean working tree?
   (If not, tell the user, so the change can be reviewed as one diff.) List the existing lint,
   type-check, test and CI config, and any `AGENTS.md`/`CLAUDE.md`.

3. **Preview, then copy:**
   ```bash
   bash STARTER/scripts/install-guardrails.sh <stack> <project-dir> --dry-run
   bash STARTER/scripts/install-guardrails.sh <stack> <project-dir>
   ```
   `.github/` must end up at the git root. In a monorepo app folder, move the copied CI
   workflow there and set its `working-directory`, rather than leaving it in the subfolder.

4. **Resolve what the script reported:**
   - Each `CONFLICT`: merge as described in "The one rule". Typical cases: an existing
     `pyproject.toml` (merge in the `[tool.ruff*]` and `[tool.mypy*]` tables), an existing
     `eslint.config.mjs` or `.oxlintrc.json` (Vite templates ship one), an existing `AGENTS.md`/`CLAUDE.md` (append the starter's sections).
   - Next.js / Vite / Node.js: merge the `scripts` from `package.json.snippet` into `package.json`.
   - Vite: add `vitest.config.ts` to the `include` list of `tsconfig.node.json`.
   - Ask the user for the CODEOWNERS owner; do not guess it.
   - Install the dev dependencies listed in the starter's README for this stack.

5. **Run the verify command** (`make verify` / `npm run verify` / `./verify.sh`).
   - Errors in the new guardrail setup itself: fix the setup.
   - Many errors in existing code: do not fix them all and do not loosen rules. Fix only what is
     safe and behavior-neutral; list the rest as a legacy baseline the user can clean up
     gradually (see step 3 of `STARTER/templates/PROMPT_SETUP.md`). Ask the user before
     changing any business logic.

6. **Draft `FEATURE_MAP.md`** from the routes/screens you find in the code. Mark every entry
   you inferred with `<!-- DRAFT: check -->` so a human confirms it.

7. **Report** to the user:
   - files copied, conflicts and how each was merged, edits made to the copies;
   - the `verify` result, with its output;
   - what is left for them: branch protection on GitHub (the "Locking Guardrail
     Configuration" section of the starter's README), legacy errors, `FEATURE_MAP.md` drafts.
