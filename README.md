<p align="center">
  <img src="assets/logo.svg" alt="KelasSaku logo" width="640">
</p>

<h1 align="center">KelasSaku</h1>
<p align="center"><strong>Belajar tetap jalan, meski internet tidak.</strong></p>
<p align="center">
  <img alt="Status" src="https://img.shields.io/badge/status-planned%20wave%203-9A3412">
  <img alt="Founder" src="https://img.shields.io/badge/founder-Abdulloh%20Hafidz-111827">
</p>

## Status

**Planned — Wave 3, belum dibangun.** Repo ini berisi logo, brand detail, dan rencana produk. Belum ada mitra sekolah, user, atau penjualan.

Repo ini saat ini berisi logo, brand detail, dan rencana produk. Kode menyusul setelah tahap build/QA produk ini selesai — tidak ada fitur yang diklaim live.

## Masalah

Aplikasi belajar mengasumsikan internet selalu ada. Bagi banyak pelajar Indonesia, kuota dan sinyal adalah tembok nyata untuk mengakses materi dan latihan soal.

## Untuk siapa

Pelajar Indonesia dengan internet terbatas atau tidak stabil, guru, dan komunitas belajar mereka.

## Flow MVP

1. Unduh paket pelajaran sekali saat ada internet.
2. Materi, kuis, dan progres berjalan penuh offline di ponsel.
3. Sinkron hasil saat online lagi.
4. Guru menugaskan paket mingguan untuk kelasnya.

## Fitur & arah produk

- Mode offline penuh setelah paket terunduh.
- Kuis dengan umpan balik langsung tanpa koneksi.
- Progres tersimpan lokal dan tersinkron kemudian.

## Roadmap

- [ ] Satu guru/komunitas belajar sebagai pilot kelas.
- [ ] Paket konten pertama dengan izin dan akurasi kurikulum.
- [ ] Model B2B sekolah/yayasan/CSR, gratis untuk siswa.

## Catatan stack produk ini

Belum ada kode. Target: paket konten terunduh, penyimpanan lokal, kuis offline, sinkronisasi progres.

## Tech Stack & Architecture

> Status jujur: bagian ini adalah **arsitektur target / rencana integrasi**. Kode di repo ini belum tentu sudah memakai stack di bawah — lihat bagian Status untuk kondisi sebenarnya. Tidak ada klaim integrasi yang belum terjadi.

| Lapisan | Pilihan target | Catatan |
|---|---|---|
| Frontend | Next.js + TypeScript | App Router, server components bila cocok |
| UI | shadcn/ui + Tailwind CSS | Komponen dimiliki sendiri di repo, bukan black box |
| Autentikasi | Better Auth (pilihan utama) | Clerk dicatat sebagai alternatif bila kebutuhan berubah |
| Backend & data | Supabase (Postgres + Storage) | Row Level Security wajib aktif di semua tabel user |
| Deploy | Vercel dan/atau Cloudflare | Dipilih per produk berdasarkan kebutuhan edge/storage |
| Email transaksional | Resend (rencana) | Hanya setelah domain pengirim terverifikasi |

Kode integrasi Supabase sudah ada di repo ini dan siap dihubungkan nanti: `src/lib/supabase/client.ts` (browser client, anon key, aman mode demo tanpa env), `src/lib/supabase/server.ts` (server client, service role hanya di server), `src/lib/env.ts` (validasi env: demo vs production), dan `supabase/migrations/0001_init.sql` (tabel inti produk ini + `owner_id` + RLS default-deny + policy owner-only). Langkah menghubungkan project ada di [docs/SUPABASE.md](docs/SUPABASE.md). **Belum ada project Supabase live yang terhubung ke repo ini.**

Prinsip: rahasia hanya lewat environment variables (lihat `.env.example`, tanpa nilai), tidak ada secret di repo, dan setiap tabel Supabase yang menyimpan data user wajib RLS sebelum dipakai produksi.

## Brand

| Elemen | Detail |
|---|---|
| Nama | KelasSaku (working title — menunggu cek brand/trademark final sebelum peluncuran komersial) |
| Tagline | Belajar tetap jalan, meski internet tidak. |
| Logo | `assets/logo.svg` — mark geometris original + wordmark, terbaca di ukuran kecil |
| Warna utama | `#9A3412` |
| Warna aksen | `#FDBA74` |
| Warna latar lembut | `#FFF7ED` |
| Tipografi | Headline: Plus Jakarta Sans tebal dan bersahabat. Body: Inter, ukuran besar agar terbaca di ponsel murah. |
| Voice/tone | Sederhana, menyemangati, Bahasa Indonesia yang mudah dipahami pelajar dan orang tua. |

## Founder

Dibangun oleh **Abdulloh Hafidz** (Hafidz Dev) — full-stack developer & SEO dari Indonesia.
Portfolio: [abdullohhafidz.web.id](https://abdullohhafidz.web.id)

Produk ini bagian dari portofolio 10 produk yang dibangun bertahap dengan prinsip:
produk benar-benar dipakai user nyata dulu, baru fitur dan credit menyusul.
Angka user/penjualan hanya dilaporkan apa adanya — nol disebut nol.

## Lisensi

All rights reserved — prototype, not open source. Kode dan brand di repo ini milik Abdulloh Hafidz; repo publik untuk transparansi build-in-public, bukan lisensi penggunaan.
