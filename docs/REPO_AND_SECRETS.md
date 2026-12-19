# Repo publik (code name), repo privat, dan rahasia

## Struktur open-core (model Chromium/Chrome)
| Repo | Visibilitas | Isi | Lisensi |
|---|---|---|---|
| `calaverite` | Publik | Semua kode inti, flavor `oss`, test, CI build | GPL-3.0-or-later (disarankan) |

Build `oss` harus bisa dirakit siapa pun dari repo publik saja. Build `play` = repo publik + vault (di-link sebagai Gradle included build lewat path di `local.properties`: `vault.dir=../calaverite-vault`). Kalau `vault.dir` tidak ada, flavor `play` tidak didaftarkan, jadi CI publik tetap hijau.

## Penamaan supaya ganti nama di hari rilis = satu tempat
| Hal | Flavor `oss` (publik) | Flavor `play` (vault) |
|---|---|---|
| `namespace` (package Kotlin) | `id.calaverite` (code name, permanen di kode) | sama |
| `applicationId` | `io.github.<github-user>.calaverite` | `<lihat vault>` (**permanen setelah upload pertama ke Play, termasuk internal testing**) |
| Ikon | ikon netral code name | ikon rilis |
| Layar About, Share text, user-agent, nama file ekspor | ambil dari `BuildConfig.BRAND_*`, bukan hardcode | diisi vault |


`applicationId` beda antara oss dan play, jadi build oss tidak bisa menimpa app Play di HP orang, dan dua-duanya bisa terpasang berdampingan.

## Lisensi: apa yang benar-benar dilindungi
- **Code name bukan enkripsi.** Repo publik bisa di-clone, dibuild, dan diunggah ulang orang lain. Yang melindungi kamu: lisensi, merek dagang, kunci yang tidak pernah masuk repo, dan pipeline rilis.
- **Apache-2.0/MIT**: siapa pun boleh membuat versi tertutup berbayar dari kode kamu. Tidak disarankan untuk core.
- **Source-available (mis. PolyForm Noncommercial)**: melarang pemakaian komersial, tapi bukan "open source" dan F-Droid tidak menerimanya.

## Yang TIDAK BOLEH masuk repo (publik maupun vault)

## Cek sebelum push pertama
```bash
git status --ignored            # pastikan file rahasia di daftar ignored
```
Aktifkan GitHub secret scanning + push protection (Settings -> Code security).

## Catatan soal "ganti PC"
