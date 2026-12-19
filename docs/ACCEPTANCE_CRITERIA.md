# Acceptance criteria — Calaverite


| Versi | Kriteria |
|---|---|
| 0.2.1 | CI hijau; APK oss terpasang |
| 0.2.2 | DB tidak terbaca tanpa kunci (uji: tarik file DB lewat `adb` di debug, tidak bisa dibuka sqlite3) |
| 0.2.3 | Package di luar allowlist tidak pernah masuk log/DB; listener hidup lagi setelah app di-swipe dan setelah reboot |
| 0.2.4 | Korpus GoPay/OVO/DANA ≥ 95% benar; OTP & promo diabaikan |
| 0.2.5 | 6 sumber ≥ 95% di korpus; notifikasi ganda tidak membuat 2 transaksi |
| 0.2.6 | ≥ 85% transaksi korpus terkategori benar tanpa koreksi; koreksi user dipakai untuk transaksi berikutnya dari merchant sama |
| 0.2.7 | Disclosure muncul sebelum dialog sistem akses notifikasi; konfirmasi 1 tap dari notifikasi bekerja |
| 0.2.8 | Widget update ≤ 1 menit setelah transaksi; biometrik mengunci app saat kembali dari background > 1 menit |
| 0.2.10 | 7 hari pemakaian nyata di HP user: ≥ 90% transaksi tercatat otomatis; crash < 0,5% |
