# Feature Map

> Peta fitur dari sudut pandang pengguna, supaya AI coding agent dan developer memakai kosakata yang sama saat *runtime verification*.
> Isi tiap fitur dengan: **di mana** (route/layar), **cara mencoba** (langkah), **hasil yang diharapkan**, dan **penanda** (`data-testid` / `Key` / selector) agar agen tidak perlu menebak.
> Contoh di bawah untuk aplikasi chat. Ganti dengan fitur aplikasi Anda.

## Cara Menjalankan Aplikasi

- Perintah: `npm run dev` / `uvicorn app.main:app --reload` / `flutter run`
- URL / device: `http://localhost:3000`
- Akun uji: `test@example.com` (password di `.env.example`, jangan commit kredensial asli)

## Sidebar Kiri

| Fitur | Lokasi | Cara mencoba | Hasil yang diharapkan | Penanda |
|---|---|---|---|---|
| Daftar percakapan | `/` sidebar | Buka halaman utama | Riwayat chat tampil, terbaru di atas | `data-testid="chat-list"` |
| Chat baru | `/` sidebar | Klik **New Chat** | Area utama kosong, URL berubah ke `/c/<id>` | `data-testid="new-chat"` |
| Pencarian | `/` sidebar | Tekan `Cmd+K` / `Ctrl+K`, ketik kata kunci | Daftar terfilter sesuai kata kunci | `data-testid="search-input"` |

## Area Utama

| Fitur | Lokasi | Cara mencoba | Hasil yang diharapkan | Penanda |
|---|---|---|---|---|
| Kirim pesan | `/c/<id>` | Ketik teks, tekan `Enter` | Pesan muncul, indikator loading tampil lalu hilang | `data-testid="composer"` |
| Baris baru | `/c/<id>` | `Shift+Enter` di input | Kursor pindah baris, pesan belum terkirim | `data-testid="composer"` |

## Alur Kritis (wajib dicek bila tersentuh)

1. **Login → kirim pesan pertama → muat ulang halaman → pesan masih ada.**
2. _Tambahkan alur lain yang tidak boleh rusak._

## Sinyal Error yang Harus Dicek

- Console browser: tidak ada error merah.
- Log server/terminal: tidak ada stack trace.
- Tab network: tidak ada request 4xx/5xx yang tidak diharapkan.
