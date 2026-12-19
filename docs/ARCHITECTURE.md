# Arsitektur — Calaverite

## Modul
```
:app
:core:parser        // MURNI Kotlin: SourceRule, Parser, Deduper, MerchantDictionary, Categorizer — wajib test korpus
:feature:onboarding :feature:inbox (konfirmasi) :feature:ledger :feature:budget :feature:settings
:listener           // NotificationListenerService (tipis: filter allowlist -> kirim ke parser)
:widget             // Glance + TileService
```

## Alur
```
StatusBarNotification (allowlist?) -> NotificationSnapshot(pkg, title, text, bigText, postTime)
  -> SourceRule[pkg].parse() -> ParsedTx(amount, direction, merchant, confidence)
  -> Deduper (pkg+amount+±2 menit) -> Categorizer -> Transaction (Room)
  -> confidence < 0.8 -> InboxItem (butuh konfirmasi)
```

## Korpus parser
`core/parser/src/test/resources/corpus/<source>/*.json` berisi contoh notifikasi **yang sudah disensor** (nominal acak, nama diganti). Tiap bug format baru = tambah file korpus + test. Jangan pernah commit notifikasi asli user.

## Keamanan
- Backup: `android:allowBackup="false"` di MVP (data keuangan), dokumentasikan.

## Titik ekstensi
- `FeatureGate` dan `ExtensionRegistry` di `:core:extensions`. Flavor `oss` memasang implementasi bawaan (`DefaultFeatureGate`, registry kosong).
- Flavor lain boleh memasang modul tambahan lewat Hilt tanpa mengubah kode di repo ini.
- Branding: `BrandConfig` diinjeksi Hilt per flavor.
