# CLAUDE.md — calaverite

Repo publik dengan code name **calaverite**. Lisensi GPL-3.0-or-later. Build publik = flavor `oss`.

## Konteks privat
Konteks produk (arah produk, fitur tambahan, rencana lengkap tiap versi) ada di repo privat yang di-checkout di sebelah repo ini: `../calaverite-vault/`. Kalau folder itu bisa dibaca, mulai dari `../calaverite-vault/CLAUDE.md`. Isinya hanya untuk kamu baca saat bekerja; **tidak pernah** disalin ke repo ini. Kalau folder itu tidak ada, kerjakan hanya yang tertulis di repo ini.

## Baca dulu (urutan)
1. `docs/plan/<versi>.md` — file versi yang diminta (daftar di `docs/IMPLEMENTATION_PLAN.md`).
2. `docs/ACCEPTANCE_CRITERIA.md`, `docs/ARCHITECTURE.md`, `docs/SPEC.md` — hanya bagian yang dibutuhkan.
Jangan scan seluruh repo.

## Perintah
- `/implement <versi>` — lihat `.claude/commands/implement.md`.
- `fix: <log>` — cari penyebab dari log, sebut file:baris, perbaiki minimal, tambah test regresi.

## Aturan bocor (WAJIB)
Repo ini bisa dibaca siapa pun. Yang TIDAK BOLEH muncul di file repo ini, pesan commit, nama branch, judul/isi PR, judul/isi issue, komentar kode, nama kelas, string UI, atau log CI:
- isi atau ringkasan dokumen di `../calaverite-vault/` (arah produk, strategi, rencana fitur tambahan);
- nama rilis, applicationId rilis, ikon/warna rilis;
- harga, ID produk pembelian, model monetisasi, proyeksi pendapatan, pasar target;
- deskripsi atau spesifikasi fitur tambahan yang hanya ada di build rilis.
Fitur tambahan ditulis di modul repo privat. Repo ini hanya punya titik ekstensi netral (`:core:extensions`: `FeatureGate`, `ExtensionRegistry`) dengan nama yang tidak menjelaskan apa yang dipasang di sana.
Sebelum commit jalankan `./scripts/leak-check.sh` (pola diambil dari `../calaverite-vault/LEAK_PATTERNS.txt`). CI juga mengecek ulang.
Kalau ragu sebuah kalimat boleh masuk repo ini: jangan tulis, tanya user.

## Rahasia teknis
Keystore, password, API key, `local.properties` tidak pernah masuk repo mana pun. Lihat `docs/REPO_AND_SECRETS.md`.
