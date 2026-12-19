# Spesifikasi produk — Calaverite

## Ringkas
Pencatat pengeluaran otomatis dari notifikasi transaksi, semua diproses di perangkat tanpa server.

## Target user
Pekerja muda, mahasiswa, driver ojol yang memakai 2–4 dompet digital.

## Sumber MVP (verifikasi package name di HP sendiri sebelum coding)
| Sumber | Package (cek ulang) |
|---|---|
| GoPay | com.gojek.gopay (app GoPay) dan com.gojek.app (notifikasi GoPay di Gojek) |
| OVO | ovo.id |
| DANA | id.dana |
| ShopeePay | com.shopee.id |
| BCA | com.bca.mybca.omni.android (myBCA), com.bca (BCA mobile) |
| BRI | id.co.bri.brimo |
Disimpan sebagai `sources.json` di assets (bisa diperbarui lewat rilis).

## Fitur MVP (1.0)
| ID | Fitur |
|---|---|
| F1 | Onboarding + prominent disclosure + minta akses notifikasi |
| F2 | Parser per sumber -> transaksi (nominal, arah, merchant, waktu, sumber) |
| F3 | Antrean konfirmasi: transaksi ragu dikonfirmasi 1 tap (dari notifikasi Calaverite) |
| F4 | Kategori otomatis (aturan + kamus merchant lokal) + koreksi yang dipelajari |
| F5 | Ringkasan harian/bulanan, budget bulanan total |
| F6 | Widget "pengeluaran hari ini" + QS tile "catat manual" |
| F7 | Riwayat |
| F9 | Kunci biometrik |

## Di luar MVP
OCR struk (ML Kit, v1.5), split bill, backup terenkripsi ke Google Drive milik user (v2), lebih banyak bank (v1.1).

## Non-fungsional
- minSdk 26, targetSdk 37; database terenkripsi; raw notification text dihapus ≤ 24 jam.
- Android 15+: notifikasi sensitif (OTP) bisa disembunyikan dari listener; parser harus tahan isi kosong.
- Hemat baterai: listener tidak melakukan kerja berat; parsing di coroutine IO, < 20 ms per notifikasi.
- OEM: panduan "jangan dioptimasi baterai" per merek (Xiaomi, Oppo, Vivo, Samsung) di Settings.

## Izin
BIND_NOTIFICATION_LISTENER_SERVICE (akses notifikasi, diaktifkan user), POST_NOTIFICATIONS, USE_BIOMETRIC. Tidak ada INTERNET, READ_SMS, QUERY_ALL_PACKAGES.
