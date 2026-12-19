# Prompt siap pakai — calaverite

Salin apa adanya ke Claude Duet / Claude Code. Ganti yang di dalam <...>.

## Mulai sesi (sekali per sesi)
```
Baca CLAUDE.md saja (dan ../calaverite-vault/CLAUDE.md bila ada). Jangan baca file lain dulu. Jawab "siap" + versi terakhir di CHANGELOG.md.
```

## Implement satu versi
```
/implement 0.2.<N>
```
(CLAUDE.md sudah menjelaskan artinya: baca bagian versi itu di docs/IMPLEMENTATION_PLAN.md, kerjakan scope itu saja, jalankan lint + unit test + assembleOssDebug, update CHANGELOG, tulis langkah tes manual.)

## Bug dari tes manual Fedora
```
fix: versi 0.2.<N>, HP <merek/model>, Android <versi>
Langkah: <1, 2, 3>
Harapan: <...>  Kenyataan: <...>
Log:
<tempel 50 baris sebelum error s/d 100 baris sesudahnya>
```

## Issue GitHub jadi kerja
```
Kerjakan issue #<nomor>. Baca hanya: isi issue, file yang disebut di bagian "Area" issue, dan ARCHITECTURE.md. Branch: issue-<nomor>. Selesai = test hijau + ringkasan diff.
```



## Hemat credit
- Satu sesi = satu versi. Tutup sesi setelah versi selesai.
- Jangan minta "baca seluruh repo".
- Untuk ubahan UI kecil (warna, teks, padding), kerjakan sendiri di Android Studio.
