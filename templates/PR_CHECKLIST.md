# Checklist Verifikasi PR AI Agent

## Deterministik (Wajib)
- [ ] Lint & Type Check lulus tanpa error (tidak ada `eslint-disable`, `# noqa`, `@ts-ignore`, atau `// ignore:` baru)
- [ ] Unit / integration test lulus (mencakup kasus normal dan edge case utama)
- [ ] Tidak ada komentar panjang yang membenarkan *workaround* atau *quick-fix*

## Runtime Verification
- [ ] Agen sudah menjalankan aplikasi secara langsung sesuai `FEATURE_MAP.md`
- [ ] Tidak ada error di console browser maupun log terminal/network

## Artefak Review
- [ ] Screenshot atau video pendek terlampir (untuk perubahan UI)
- [ ] Diagram state / alur (jika logika atau transisi state kompleks)
