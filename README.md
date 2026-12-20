# AI Agent Guardrails Starter

Starter repository untuk menyiapkan **lingkungan kerja yang ramah AI coding agent** (deterministic guardrails, batas arsitektur, `FEATURE_MAP.md`, dan skrip verifikasi tunggal) berdasarkan prinsip dari talk *"All Code Is Slop (Except Mine)"*

**Tujuan:** AI coding agent bisa menulis kode dengan cepat tanpa merusak kualitas codebase (tanpa *slop*). Caranya dengan aturan yang dikunci tool, bukan instruksi yang mudah dilupakan agen.

Tersedia template siap pakai untuk tiga stack:
- **Python / FastAPI** (`python-fastapi/`)
- **Next.js / TypeScript** (`nextjs-ts/`)
- **Flutter / Dart** (`flutter-dart/`)

## Goal dan Cara Repo Ini Mencapainya

| Goal | Diwujudkan oleh |
|---|---|
| **1. Cegah bug & anti-pattern sejak awal (deterministik).** Pelanggaran langsung menggagalkan verifikasi, bukan sekadar diingatkan lewat prompt. | Ruff + mypy strict + `.importlinter` (Python), ESLint ketat (Next.js), `analysis_options.yaml` strict (Flutter), `scripts/check-suppressions.sh` |
| **2. Satu perintah verifikasi.** Agen belum dianggap selesai sebelum `verify` hijau tanpa komentar disable. | `make verify` / `npm run verify` / `./verify.sh`, definisi "selesai" di `templates/AGENTS.md` |
| **3. Kosakata yang sama untuk runtime verification.** Agen tidak menebak lokasi fitur atau alur UI. | `templates/FEATURE_MAP.md` (lokasi, cara mencoba, hasil yang diharapkan, penanda) |
| **4. Review cepat & siap otomasi.** Reviewer menilai artefak, bukan membaca kode baris demi baris. | `templates/PR_CHECKLIST.md`, workflow CI `.github/workflows/verify.yml` per stack |

## Cara Menggunakan

1. **Clone repo ini:**
   ```bash
   git clone <url-repo-anda>.git
   cd ai-agent-guardrails-starter
   ```
2. **Salin ke root proyek Anda** (atau pakai `templates/PROMPT_SETUP.md` agar AI coding agent memasangnya tanpa merusak fitur yang sedang berjalan):
   - Seluruh isi folder stack Anda, **termasuk** folder tersembunyi `.github/` (workflow CI + `CODEOWNERS`)
   - `scripts/check-suppressions.sh` → `scripts/`
   - `templates/AGENTS.md` → `AGENTS.md` (dan/atau `CLAUDE.md`)
   - `templates/FEATURE_MAP.md` → `FEATURE_MAP.md`, lalu isi dengan fitur aplikasi Anda
   - `templates/PR_CHECKLIST.md` → `.github/pull_request_template.md`
3. **Pasang dependensi dev:**
   - Python/FastAPI: `pip install ruff import-linter mypy pytest` (ubah `root_package` di `.importlinter` jika package Anda bukan `app`)
   - Next.js/TS: `npm i -D eslint @eslint/eslintrc eslint-config-next typescript vitest` (Node >= 20.11), lalu gabungkan `package.json.snippet` ke `package.json`
   - Flutter/Dart: `flutter pub add --dev flutter_lints`
4. **Jalankan verifikasi:**
   - Python/FastAPI: `make verify` (cek suppression → format → ruff + import boundary → mypy → pytest)
   - Next.js/TS: `npm run verify` (cek suppression → eslint → tsc → vitest)
   - Flutter/Dart: `./verify.sh` (cek suppression → pub get → format → analyze → test)

> **Repo existing dengan banyak error lama?** `check-suppressions.sh` hanya memeriksa baris yang *baru ditambahkan* dibanding `main`, jadi `noqa` lama tidak memblokir. Untuk error lint lama, ikuti strategi baseline di langkah 3 `PROMPT_SETUP.md`.

## Mengunci Konfigurasi Guardrail (CODEOWNERS + Branch Protection)

Larangan melonggarkan config di `AGENTS.md` hanya berupa instruksi. Supaya benar-benar terkunci di GitHub:

1. Ganti `@pemilik-repo` di `.github/CODEOWNERS` dengan username atau tim GitHub Anda.
2. Buka **Settings → Rules → Rulesets → New branch ruleset** (atau **Settings → Branches → Add rule**) untuk branch `main`, lalu aktifkan:
   - **Require a pull request before merging**
   - **Require review from Code Owners**
   - **Require status checks to pass** → pilih check `verify`
   - **Block force pushes**

Hasilnya: PR kode biasa cukup lolos `verify`, sedangkan PR yang menyentuh file guardrail tidak bisa di-merge tanpa persetujuan code owner.

> **Catatan:** GitHub tidak mengizinkan Anda meng-approve PR buatan sendiri. Jika agen membuka PR dengan akun Anda, review code owner tidak bisa dipenuhi. Pilihannya: jalankan agen dengan akun/bot terpisah, atau di repo pribadi cukup aktifkan **Require status checks** dan selalu cek diff file guardrail sebelum merge.

## Isi Repo

```text
ai-agent-guardrails-starter/
├── README.md
├── LICENSE                     # MIT License
├── .gitignore
├── .gitattributes              # Paksa LF untuk skrip shell & Makefile
├── scripts/
│   └── check-suppressions.sh   # Tolak `noqa`/`eslint-disable`/`@ts-ignore`/`// ignore:` baru
├── templates/
│   ├── AGENTS.md               # Aturan kerja & definisi "selesai" untuk agen
│   ├── PROMPT_SETUP.md         # Prompt copy-paste untuk audit & setup di repo existing
│   ├── FEATURE_MAP.md          # Peta fitur untuk runtime verification
│   └── PR_CHECKLIST.md         # Checklist artefak verifikasi sebelum merge PR agen
├── python-fastapi/
│   ├── .github/                # workflows/verify.yml + CODEOWNERS
│   ├── pyproject.toml          # Ruff ketat + mypy strict
│   ├── .importlinter           # Batas arsitektur api -> services -> repositories
│   └── Makefile                # Perintah tunggal `make verify`
├── nextjs-ts/
│   ├── .github/                # workflows/verify.yml + CODEOWNERS
│   ├── eslint.config.mjs       # Larang any, @ts-ignore, hack comments, import admin di client
│   └── package.json.snippet    # Script `verify`
└── flutter-dart/
    ├── .github/                # workflows/verify.yml + CODEOWNERS
    ├── analysis_options.yaml   # Dart strict mode & Flutter lint rules
    └── verify.sh               # Perintah tunggal verifikasi Flutter
```

## Lisensi

MIT — lihat [LICENSE](LICENSE).
