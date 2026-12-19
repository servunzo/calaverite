---
description: Kerjakan satu versi (contoh: /implement 0.2.1)
---
Versi yang diminta: $ARGUMENTS

1. Baca `docs/plan/$ARGUMENTS.md` di repo ini (bagian publik). Kalau tidak ada, berhenti: versi itu milik repo lain.
2. Kalau folder `../calaverite-vault/` bisa dibaca: baca `../calaverite-vault/CLAUDE.md`, lalu `../calaverite-vault/plan/$ARGUMENTS.md` (rencana lengkap versi ini, termasuk bagian privat dan langkah user). Kalau tidak bisa dibaca, kerjakan bagian publik saja.
3. Buat branch `v$ARGUMENTS` di repo ini, dan di `../calaverite-vault` bila versi ini punya task privat.
4. Task yang ditandai "repo privat" HANYA ditulis di `../calaverite-vault`. Di repo ini cukup titik ekstensi netral.
5. Aturan bocor (WAJIB, lihat CLAUDE.md): jangan pernah menyalin, mengutip, atau meringkas isi repo privat ke repo ini, ke pesan commit, nama branch, judul PR, judul issue, atau komentar kode.
6. Jalankan verifikasi di file versi + `./scripts/leak-check.sh`. Perbaiki sampai hijau.
7. Update CHANGELOG.md dengan kalimat netral. Commit: `v$ARGUMENTS: <ringkas, netral>`.
8. Berhenti dan tulis ringkasan 3 baris + langkah KAMU (dari file versi privat bila ada, kalau tidak dari file publik).
9. `fix:` + log = cari penyebab, perbaiki minimal, test regresi. `ok, merge` = push dan buka PR (di kedua repo bila ada perubahan privat). Jangan merge sendiri.
