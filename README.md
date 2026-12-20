# AI Agent Guardrails Starter

Starter repository untuk menyiapkan **lingkungan kerja yang ramah AI coding agent** (deterministic guardrails, batas arsitektur, `FEATURE_MAP.md`, dan skrip verifikasi tunggal) berdasarkan prinsip dari talk *"All Code Is Slop (Except Mine)"* — Lauren Tan (SpaceXSI).

Tersedia template siap pakai untuk tiga stack:
- **Python / FastAPI** (`python-fastapi/`)
- **Next.js / TypeScript** (`nextjs-ts/`)
- **Flutter / Dart** (`flutter-dart/`)

## Cara Menggunakan

1. **Clone repo ini:**
   ```bash
   git clone <url-repo-anda>.git
   cd ai-agent-guardrails-starter
   ```
2. **Salin template** sesuai tech stack ke root proyek Anda (atau gunakan `templates/PROMPT_SETUP.md` agar AI coding agent memasangnya secara otomatis tanpa merusak fitur yang sedang berjalan).
3. **Jalankan verifikasi:**
   - Python/FastAPI: `make verify`
   - Next.js/TS: `npm run verify`
   - Flutter/Dart: `bash verify.sh` (atau jalankan perintah di dalam `Makefile`)

## Isi Repo

```text
ai-agent-guardrails-starter/
├── README.md
├── LICENSE                     # MIT License
├── .gitignore
├── templates/
│   ├── PROMPT_SETUP.md         # Prompt copy-paste untuk audit & setup di repo existing
│   ├── FEATURE_MAP.md          # Template peta fitur untuk runtime verification
│   └── PR_CHECKLIST.md         # Checklist verifikasi sebelum merge PR agen
├── python-fastapi/
│   ├── pyproject.toml          # Konfigurasi Ruff ketat (E, F, I, B, UP, ANN, T20, BLE, ASYNC)
│   ├── .importlinter           # Batas arsitektur api -> services -> repositories
│   └── Makefile                # Perintah tunggal `make verify`
├── nextjs-ts/
│   ├── eslint.config.mjs       # ESLint flat config (larang any, hack comments, cross-layer import)
│   └── package.json.snippet    # Contoh script `verify`
└── flutter-dart/
    ├── analysis_options.yaml   # Dart strict mode & Flutter lint rules
    └── verify.sh               # Perintah tunggal verifikasi Flutter
```
