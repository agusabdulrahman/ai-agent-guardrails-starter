# Aturan Kerja untuk AI Coding Agent

> Salin ke root proyek sebagai `AGENTS.md` (dan/atau `CLAUDE.md`). File ini dibaca agen di awal setiap sesi.

## Definisi "Selesai"

Pekerjaan **belum selesai** sampai semua poin ini terpenuhi:

1. Perintah verifikasi tunggal **hijau**:
   - Python/FastAPI: `make verify`
   - Next.js/TS: `npm run verify`
   - Flutter/Dart: `./verify.sh`
2. Perubahan yang terlihat pengguna sudah dicoba langsung di aplikasi yang berjalan, mengikuti alur di `FEATURE_MAP.md`.
3. Ringkasan akhir memuat artefak sesuai `PR_CHECKLIST.md` (output `verify`, log/screenshot runtime, diagram alur bila perlu).

Jangan menyatakan selesai, berhasil, atau "seharusnya sudah jalan" tanpa menjalankan langkah di atas.

## Dilarang

- Membungkam error dengan `# noqa`, `# type: ignore`, `eslint-disable`, `@ts-ignore`, `@ts-nocheck`, atau `// ignore:`. Perbaiki akar masalahnya. (`scripts/check-suppressions.sh` akan menggagalkan `verify`.)
- Melonggarkan konfigurasi guardrail agar `verify` lolos: `pyproject.toml` (bagian ruff/mypy), `.importlinter`, `eslint.config.mjs`, `tsconfig.json`, `analysis_options.yaml`, `Makefile`/`verify.sh`, `scripts/`, dan workflow CI. Perubahan file ini butuh persetujuan manusia (dijaga oleh `.github/CODEOWNERS`).
- Menghapus, melewati (`skip`), atau melemahkan test yang gagal.
- Menulis komentar panjang yang membenarkan *workaround*. Jika solusi bersih tidak memungkinkan, berhenti dan jelaskan masalahnya.

## Batas Arsitektur

- Python: `api` → `services` → `repositories` (satu arah, dicek `lint-imports`).
- Next.js: modul server/admin hanya diimpor dari Server Action (`actions/`) atau Route Handler (`app/api/`).
- Sesuaikan bagian ini dengan struktur proyek Anda.

## Jika Buntu

Setelah dua kali gagal memperbaiki error yang sama, berhenti. Laporkan error, apa yang sudah dicoba, dan dugaan penyebabnya, lalu minta arahan.
