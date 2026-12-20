# Prompt Setup Guardrails untuk Repo Existing

Copy-paste prompt di bawah ini ke AI coding agent Anda (Claude Code CLI, Copilot CLI, OpenCode, dll.) di root folder proyek yang sudah ada.

```text
Audit repositori ini dan siapkan lingkungan kerja yang ramah AI agent (deterministic guardrails & verification) tanpa mengubah behavior atau logika bisnis yang sedang berjalan.

Lakukan secara berurutan:

1. Identifikasi tech stack, struktur folder saat ini, linter/type-checker yang sudah terpasang, dan perintah test/build.

2. Terapkan/perketat konfigurasi lint & type check yang sesuai stack:
   - Python/FastAPI: gunakan Ruff di `pyproject.toml` (aktifkan E, F, I, B, UP, ANN, T20, BLE, ASYNC, PGH004, RUF100), mypy `strict = true`, dan buat `.importlinter` jika sudah ada pemisahan api/services/repositories.
   - Next.js/TypeScript: perketat `eslint.config.mjs` (larang `any`, `@ts-ignore`, `eslint-disable` yang tidak terpakai, `no-warning-comments` untuk hack/workaround, dan `no-restricted-imports` untuk mencegah modul server/admin bocor ke Client Component).
   - Flutter/Dart: perketat `analysis_options.yaml` (`strict-casts`, `strict-inference`, `strict-raw-types`, error untuk `avoid_print` & `use_build_context_synchronously`, serta rule `always_declare_return_types`, `prefer_const_constructors`, `cancel_subscriptions`).

3. Aturan penting saat memperbaiki error lint yang muncul di kode lama:
   - Jangan menambahkan komentar `eslint-disable`, `# noqa`, `@ts-ignore`, atau `// ignore:` untuk membungkam error.
   - Jika error terlalu banyak di kode lama, buat baseline/daftar file legacy sementara yang akan dibersihkan bertahap, atau perbaiki hanya file yang aman tanpa mengubah behavior.
   - Gunakan pesan error yang jelas dan langsung mengarah ke pola/helper pengganti.

4. Buat file `FEATURE_MAP.md` di root yang memetakan fitur utama aplikasi dari sudut pandang pengguna. Untuk tiap fitur tulis: lokasi (route/layar), cara mencoba, hasil yang diharapkan, dan penanda (`data-testid`/`Key`/selector). Sertakan cara menjalankan aplikasi dan alur kritis yang tidak boleh rusak.

5. Salin `scripts/check-suppressions.sh` (menolak komentar suppression baru, kode lama tidak dicek) dan tambahkan satu perintah verifikasi tunggal (`make verify`, script `verify` di `package.json`, atau `verify.sh`) yang menjalankan: cek suppression + format check + lint + type check + test secara berurutan.

6. Buat `AGENTS.md` (dan/atau `CLAUDE.md`) di root berisi definisi "selesai" (verify hijau + runtime verification via `FEATURE_MAP.md`), larangan membungkam error atau melonggarkan konfigurasi guardrail, dan batas arsitektur proyek ini.

7. Tambahkan workflow CI (`.github/workflows/verify.yml`) yang menjalankan perintah verifikasi pada setiap pull request, `.github/pull_request_template.md` berisi checklist artefak verifikasi, dan `.github/CODEOWNERS` yang mewajibkan review manusia untuk setiap perubahan file konfigurasi guardrail.

8. Terakhir, jalankan perintah verifikasi tersebut, tampilkan ringkasan apa yang sudah diubah, daftar temuan anti-pattern di kode lama (tanpa mengubah behavior), dan rekomendasi refactor bertahap berikutnya.
```
