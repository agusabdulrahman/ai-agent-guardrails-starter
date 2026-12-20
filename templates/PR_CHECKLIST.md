# Checklist Verifikasi PR AI Agent

> Bisa disalin ke `.github/pull_request_template.md` agar muncul otomatis di setiap PR.
> Tujuannya: reviewer menilai **artefak verifikasi**, bukan membaca kode baris demi baris.

## Deterministik (Wajib)
- [ ] `verify` hijau di CI (lint, format, type check, test, cek suppression)
- [ ] Tidak ada komentar suppression baru (`# noqa`, `# type: ignore`, `eslint-disable`, `@ts-ignore`, `// ignore:`)
- [ ] Konfigurasi guardrail tidak diubah, atau perubahannya disetujui manusia dan dijelaskan di bawah
- [ ] Test baru mencakup kasus normal dan edge case utama; tidak ada test yang dihapus atau di-skip

## Runtime Verification
- [ ] Alur di `FEATURE_MAP.md` yang tersentuh sudah dicoba langsung: _sebutkan fiturnya_
- [ ] Tidak ada error di console browser, log server, maupun request network

## Artefak Review
- [ ] Screenshot atau video pendek (untuk perubahan UI)
- [ ] Diagram state / alur (jika logika atau transisi state kompleks)
- [ ] Ringkasan: apa yang berubah, kenapa, dan risiko yang diketahui

## Catatan untuk Reviewer
<!-- Perubahan konfigurasi guardrail, keputusan desain, atau hal yang perlu dicek manual. -->
