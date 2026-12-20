<div align="center">

# 🛡️ AI Agent Guardrails Starter

**Let AI coding agents ship fast without turning your codebase into slop.**

Deterministic guardrails, architecture boundaries, a `FEATURE_MAP.md`, and a single `verify` command,<br>
ready to drop into **Python/FastAPI**, **Next.js/TypeScript**, **Vite/TypeScript**, **Node.js/TypeScript**, and **Flutter/Dart** projects.

<br>

<a href="#-supported-stacks">
  <img src="https://skillicons.dev/icons?i=py,fastapi,nextjs,vite,vitest,nodejs,ts,flutter,dart,githubactions,bash&theme=dark" alt="Tech stack: Python, FastAPI, Next.js, Vite, Vitest, Node.js, TypeScript, Flutter, Dart, GitHub Actions, Bash" />
</a>

<br><br>

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=flat-square)](LICENSE)
[![Python](https://img.shields.io/badge/Python-3776AB?style=flat-square&logo=python&logoColor=white)](python-fastapi/)
[![FastAPI](https://img.shields.io/badge/FastAPI-009688?style=flat-square&logo=fastapi&logoColor=white)](python-fastapi/)
[![Next.js](https://img.shields.io/badge/Next.js-000000?style=flat-square&logo=nextdotjs&logoColor=white)](nextjs-ts/)
[![Vite](https://img.shields.io/badge/Vite-646CFF?style=flat-square&logo=vite&logoColor=white)](vite-ts/)
[![Vitest](https://img.shields.io/badge/Vitest-6E9F18?style=flat-square&logo=vitest&logoColor=white)](vite-ts/)
[![Node.js](https://img.shields.io/badge/Node.js-5FA04E?style=flat-square&logo=nodedotjs&logoColor=white)](node-ts/)
[![TypeScript](https://img.shields.io/badge/TypeScript-3178C6?style=flat-square&logo=typescript&logoColor=white)](nextjs-ts/)
[![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white)](flutter-dart/)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white)](flutter-dart/)
[![GitHub Actions](https://img.shields.io/badge/CI-GitHub_Actions-2088FF?style=flat-square&logo=githubactions&logoColor=white)](#-goals-and-how-this-repo-achieves-them)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg?style=flat-square)](https://github.com/agusabdulrahman/ai-agent-guardrails-starter/pulls)

[Why](#-why) •
[Stacks](#-supported-stacks) •
[Goals](#-goals-and-how-this-repo-achieves-them) •
[Quick Start](#-quick-start) •
[AI Install](#-install-with-an-ai-coding-agent) •
[Locking Config](#-locking-guardrail-configuration-codeowners--branch-protection) •
[Contents](#-repository-contents)

</div>

---

## 💡 Why

Based on the principles from the talk *"All Code Is Slop (Except Mine)"*: AI coding agents forget instructions, but they can't argue with a failing build. This repo enforces quality rules **with tools instead of prompts**, so an agent is only "done" when verification is green.

## 🧱 Supported Stacks

| Stack | Folder | Guardrails | Verify command |
|---|---|---|---|
| <img src="https://skillicons.dev/icons?i=py" width="18" /> **Python / FastAPI** | [`python-fastapi/`](python-fastapi/) | Ruff, mypy strict, import-linter, pytest | `make verify` |
| <img src="https://skillicons.dev/icons?i=nextjs" width="18" /> **Next.js / TypeScript** | [`nextjs-ts/`](nextjs-ts/) | Strict ESLint, `tsc --noEmit`, Vitest | `npm run verify` |
| <img src="https://skillicons.dev/icons?i=vite" width="18" /> **Vite / TypeScript** | [`vite-ts/`](vite-ts/) | Strict oxlint (React Hooks, browser boundary), `tsc -b`, Vitest | `npm run verify` |
| <img src="https://skillicons.dev/icons?i=nodejs" width="18" /> **Node.js / TypeScript** | [`node-ts/`](node-ts/) | Strict oxlint (layer boundaries, config-only `process.env`), strict `tsconfig.json`, Vitest | `npm run verify` |
| <img src="https://skillicons.dev/icons?i=flutter" width="18" /> **Flutter / Dart** | [`flutter-dart/`](flutter-dart/) | Strict `analysis_options.yaml`, `dart format`, `flutter test` | `./verify.sh` |

All five share `scripts/check-suppressions.sh`, which rejects newly added `noqa` / `eslint-disable` / `oxlint-disable` / `@ts-ignore` / `// ignore:` comments.

## 🎯 Goals and How This Repo Achieves Them

| Goal | Implemented by |
|---|---|
| **1. Prevent bugs & anti-patterns up front (deterministically).** Violations fail verification outright instead of relying on prompt reminders. | Ruff + mypy strict + `.importlinter` (Python), strict ESLint (Next.js), strict oxlint (Vite, Node.js), strict `analysis_options.yaml` (Flutter), `scripts/check-suppressions.sh` |
| **2. One verification command.** The agent is not done until `verify` is green with no disable comments. | `make verify` / `npm run verify` / `./verify.sh`, definition of "done" in `templates/AGENTS.md` |
| **3. Shared vocabulary for runtime verification.** The agent never guesses where a feature lives or how a UI flow works. | `templates/FEATURE_MAP.md` (location, how to try, expected result, marker) |
| **4. Fast review & ready for automation.** Reviewers assess artifacts instead of reading code line by line. | `templates/PR_CHECKLIST.md`, per-stack CI workflow `.github/workflows/verify.yml` |

## 🚀 Quick Start

1. **Clone this repo:**
   ```bash
   git clone https://github.com/agusabdulrahman/ai-agent-guardrails-starter.git
   cd ai-agent-guardrails-starter
   ```
2. **Copy into your project root.** The install script copies the files byte for byte and never overwrites a file you already have (it lists those as conflicts to merge by hand):
   ```bash
   bash scripts/install-guardrails.sh <python-fastapi|nextjs-ts|vite-ts|node-ts|flutter-dart> /path/to/your-project --dry-run
   bash scripts/install-guardrails.sh <python-fastapi|nextjs-ts|vite-ts|node-ts|flutter-dart> /path/to/your-project
   ```
   It copies:
   - Everything in your stack's folder, **including** the hidden `.github/` folder (CI workflow + `CODEOWNERS`)
   - `scripts/check-suppressions.sh` → `scripts/`
   - `templates/AGENTS.md` → `AGENTS.md` (and/or `CLAUDE.md`)
   - `templates/FEATURE_MAP.md` → `FEATURE_MAP.md`, then fill it in with your app's features
   - `templates/PR_CHECKLIST.md` → `.github/pull_request_template.md`
3. **Install dev dependencies:**
   - Python/FastAPI: `pip install ruff import-linter mypy pytest` (change `root_package` in `.importlinter` if your package is not `app`)
   - Next.js/TS: `npm i -D eslint @eslint/eslintrc eslint-config-next typescript vitest` (Node >= 20.11), then merge `package.json.snippet` into `package.json`
   - Vite/TS: `npm i -D oxlint vitest jsdom`, then merge `package.json.snippet` into `package.json`, merge `.oxlintrc.json` into the one the Vite template ships, and add `vitest.config.ts` to `include` in `tsconfig.node.json`. Lint uses oxlint, not ESLint, because `typescript-eslint` does not support TypeScript 7 yet (the current `create vite` default)
   - Node.js/TS: `npm i -D typescript @types/node oxlint vitest`, then merge `package.json.snippet` into `package.json` (it sets `"type": "module"`). Keep `process.env` reads in `src/config/` and code in `src/routes`, `src/services`, `src/repositories` (rename the paths in `.oxlintrc.json` if your layers differ)
   - Flutter/Dart: `flutter pub add --dev flutter_lints`
4. **Run verification:**
   - Python/FastAPI: `make verify` (suppression check → format → ruff + import boundaries → mypy → pytest)
   - Next.js/TS: `npm run verify` (suppression check → eslint → tsc → vitest)
   - Vite/TS: `npm run verify` (suppression check → oxlint → `tsc -b` → vitest)
   - Node.js/TS: `npm run verify` (suppression check → oxlint → `tsc --noEmit` → vitest)
   - Flutter/Dart: `./verify.sh` (suppression check → pub get → format → analyze → test)

> **Existing repo with lots of legacy errors?** `check-suppressions.sh` only checks lines *newly added* relative to `main`, so existing `noqa` comments do not block you. For legacy lint errors, follow the baseline strategy in step 3 of `PROMPT_SETUP.md`.

## 🤖 Install with an AI Coding Agent

Let the agent do the setup, without letting it make up the config. The agent **copies the templates verbatim** with `install-guardrails.sh`. It only adapts the per-project values (CODEOWNERS owner, `.importlinter` package, `tsconfig.node.json` include for Vite, `FEATURE_MAP.md`), merges conflicts, and runs `verify` until it is green, without loosening any rule.

**Claude Code (skill):** install this repo as a plugin, then ask for it in plain words:

```text
/plugin marketplace add agusabdulrahman/ai-agent-guardrails-starter
/plugin install agent-guardrails@agent-guardrails
```

```text
> Set up the agent guardrails in this project
```

The skill ([`skills/agent-guardrails/SKILL.md`](skills/agent-guardrails/SKILL.md)) detects the stack, previews with `--dry-run`, copies, resolves conflicts, drafts `FEATURE_MAP.md`, runs `verify`, and reports what is left for you (such as branch protection).

**Other agents (Cursor, Copilot, Codex, OpenCode…):** clone this repo next to your project and paste the prompt from [`templates/PROMPT_SETUP.md`](templates/PROMPT_SETUP.md). Tell the agent to install the files with `scripts/install-guardrails.sh` instead of writing them itself.

## 🔒 Locking Guardrail Configuration (CODEOWNERS + Branch Protection)

The ban on loosening config in `AGENTS.md` is only an instruction. To actually enforce it on GitHub:

1. Replace `@repo-owner` in `.github/CODEOWNERS` with your GitHub username or team.
2. Open **Settings → Rules → Rulesets → New branch ruleset** (or **Settings → Branches → Add rule**) for the `main` branch and enable:
   - **Require a pull request before merging**
   - **Require review from Code Owners**
   - **Require status checks to pass** → select the `verify` check
   - **Block force pushes**

Result: regular code PRs only need to pass `verify`, while PRs that touch guardrail files cannot be merged without code-owner approval.

> **Note:** GitHub does not let you approve your own PR. If the agent opens PRs under your account, the code-owner review cannot be satisfied. Options: run the agent under a separate account/bot, or for a personal repo just enable **Require status checks** and always check the guardrail-file diff before merging.

## 📁 Repository Contents

```text
ai-agent-guardrails-starter/
├── README.md
├── LICENSE                     # MIT License
├── .gitignore
├── .gitattributes              # Force LF for shell scripts & Makefiles
├── .claude-plugin/             # plugin.json + marketplace.json (install as a Claude Code plugin)
├── skills/
│   └── agent-guardrails/
│       └── SKILL.md            # Agent skill: copy templates verbatim, adapt, run verify
├── scripts/
│   ├── install-guardrails.sh   # Copy a stack's templates into a project, never overwriting
│   └── check-suppressions.sh   # Reject new `noqa`/`eslint-disable`/`oxlint-disable`/`@ts-ignore`/`// ignore:`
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
├── vite-ts/
│   ├── .github/                # workflows/verify.yml + CODEOWNERS
│   ├── .oxlintrc.json          # Ban any, @ts-ignore, hack comments; hooks rules; browser boundary for src/
│   ├── vitest.config.ts        # Vitest merged with vite.config.ts, jsdom, `.only` fails the run
│   └── package.json.snippet    # `verify` script
├── node-ts/
│   ├── .github/                # workflows/verify.yml + CODEOWNERS
│   ├── .oxlintrc.json          # Bans + routes -> services -> repositories, process.env only in src/config/
│   ├── tsconfig.json           # strict + noUncheckedIndexedAccess, nodenext
│   ├── vitest.config.ts        # Node environment, `.only` fails the run
│   └── package.json.snippet    # `verify` script
└── flutter-dart/
    ├── .github/                # workflows/verify.yml + CODEOWNERS
    ├── analysis_options.yaml   # Dart strict mode & Flutter lint rules
    └── verify.sh               # Single Flutter verification command
```

## 📄 License

MIT — see [LICENSE](LICENSE).
