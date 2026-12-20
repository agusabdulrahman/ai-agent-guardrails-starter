# AI Agent Guardrails Starter

A starter repository for setting up an **AI-coding-agent-friendly working environment** (deterministic guardrails, architecture boundaries, `FEATURE_MAP.md`, and a single verification script), based on the principles from the talk *"All Code Is Slop (Except Mine)"*.

**Goal:** let AI coding agents write code fast without degrading codebase quality (no *slop*), by enforcing rules with tools instead of instructions the agent can forget.

Ready-to-use templates for three stacks:
- **Python / FastAPI** (`python-fastapi/`)
- **Next.js / TypeScript** (`nextjs-ts/`)
- **Flutter / Dart** (`flutter-dart/`)

## Goals and How This Repo Achieves Them

| Goal | Implemented by |
|---|---|
| **1. Prevent bugs & anti-patterns up front (deterministically).** Violations fail verification outright instead of relying on prompt reminders. | Ruff + mypy strict + `.importlinter` (Python), strict ESLint (Next.js), strict `analysis_options.yaml` (Flutter), `scripts/check-suppressions.sh` |
| **2. One verification command.** The agent is not done until `verify` is green with no disable comments. | `make verify` / `npm run verify` / `./verify.sh`, definition of "done" in `templates/AGENTS.md` |
| **3. Shared vocabulary for runtime verification.** The agent never guesses where a feature lives or how a UI flow works. | `templates/FEATURE_MAP.md` (location, how to try, expected result, marker) |
| **4. Fast review & ready for automation.** Reviewers assess artifacts instead of reading code line by line. | `templates/PR_CHECKLIST.md`, per-stack CI workflow `.github/workflows/verify.yml` |

## Usage

1. **Clone this repo:**
   ```bash
   git clone https://github.com/agusabdulrahman/ai-agent-guardrails-starter.git
   cd ai-agent-guardrails-starter
   ```
2. **Copy into your project root** (or use `templates/PROMPT_SETUP.md` to have an AI coding agent install it without breaking existing features):
   - Everything in your stack's folder, **including** the hidden `.github/` folder (CI workflow + `CODEOWNERS`)
   - `scripts/check-suppressions.sh` → `scripts/`
   - `templates/AGENTS.md` → `AGENTS.md` (and/or `CLAUDE.md`)
   - `templates/FEATURE_MAP.md` → `FEATURE_MAP.md`, then fill it in with your app's features
   - `templates/PR_CHECKLIST.md` → `.github/pull_request_template.md`
3. **Install dev dependencies:**
   - Python/FastAPI: `pip install ruff import-linter mypy pytest` (change `root_package` in `.importlinter` if your package is not `app`)
   - Next.js/TS: `npm i -D eslint @eslint/eslintrc eslint-config-next typescript vitest` (Node >= 20.11), then merge `package.json.snippet` into `package.json`
   - Flutter/Dart: `flutter pub add --dev flutter_lints`
4. **Run verification:**
   - Python/FastAPI: `make verify` (suppression check → format → ruff + import boundaries → mypy → pytest)
   - Next.js/TS: `npm run verify` (suppression check → eslint → tsc → vitest)
   - Flutter/Dart: `./verify.sh` (suppression check → pub get → format → analyze → test)

> **Existing repo with lots of legacy errors?** `check-suppressions.sh` only checks lines *newly added* relative to `main`, so existing `noqa` comments do not block you. For legacy lint errors, follow the baseline strategy in step 3 of `PROMPT_SETUP.md`.

## Locking Guardrail Configuration (CODEOWNERS + Branch Protection)

The ban on loosening config in `AGENTS.md` is only an instruction. To actually enforce it on GitHub:

1. Replace `@repo-owner` in `.github/CODEOWNERS` with your GitHub username or team.
2. Open **Settings → Rules → Rulesets → New branch ruleset** (or **Settings → Branches → Add rule**) for the `main` branch and enable:
   - **Require a pull request before merging**
   - **Require review from Code Owners**
   - **Require status checks to pass** → select the `verify` check
   - **Block force pushes**

Result: regular code PRs only need to pass `verify`, while PRs that touch guardrail files cannot be merged without code-owner approval.

> **Note:** GitHub does not let you approve your own PR. If the agent opens PRs under your account, the code-owner review cannot be satisfied. Options: run the agent under a separate account/bot, or for a personal repo just enable **Require status checks** and always check the guardrail-file diff before merging.

## Repository Contents

```text
ai-agent-guardrails-starter/
├── README.md
├── LICENSE                     # MIT License
├── .gitignore
├── .gitattributes              # Force LF for shell scripts & Makefiles
├── scripts/
│   └── check-suppressions.sh   # Reject new `noqa`/`eslint-disable`/`@ts-ignore`/`// ignore:`
├── templates/
│   ├── AGENTS.md               # Working rules & definition of "done" for agents
│   ├── PROMPT_SETUP.md         # Copy-paste prompt for auditing & setting up an existing repo
│   ├── FEATURE_MAP.md          # Feature map for runtime verification
│   └── PR_CHECKLIST.md         # Verification-artifact checklist before merging agent PRs
├── python-fastapi/
│   ├── .github/                # workflows/verify.yml + CODEOWNERS
│   ├── pyproject.toml          # Strict Ruff + mypy strict
│   ├── .importlinter           # Architecture boundary api -> services -> repositories
│   └── Makefile                # Single `make verify` command
├── nextjs-ts/
│   ├── .github/                # workflows/verify.yml + CODEOWNERS
│   ├── eslint.config.mjs       # Ban any, @ts-ignore, hack comments, admin imports in client code
│   └── package.json.snippet    # `verify` script
└── flutter-dart/
    ├── .github/                # workflows/verify.yml + CODEOWNERS
    ├── analysis_options.yaml   # Dart strict mode & Flutter lint rules
    └── verify.sh               # Single Flutter verification command
```

## License

MIT — see [LICENSE](LICENSE).
