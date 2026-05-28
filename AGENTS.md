# AGENTS.md — hendkasirpc

**Aplikasi desktop Windows (Flutter) — Hend Kasir (PC).**
Proyek ini adalah versi desktop dari aplikasi Android `hend_kasir`. Gunakan AGENTS.md ini sebagai panduan arsitektur, database, dan konvensi agar sinkron dengan Android.

---

## Stack

| Layer | Pustaka |
|---|---|
| Framework | Flutter (Dart SDK ^3.11.5) |
| State Management | `flutter_bloc` ^9 + `equatable` ^2 |
| Database | `drift` ^2 + `sqlite3_flutter_libs` (SQLite ORM, native FFi) |
| DI | `get_it` |
| Cloud Sync | `supabase_flutter` (offline-first, sync periodik) |
| Linting | `flutter_lints` ^6 |
| Font | Inter (via `AppTypography`) |

## Commands

| Perintah | Kegunaan |
|---|---|
| `flutter run -d windows` | Jalankan debug di Windows |
| `flutter analyze` | Lint + typecheck (jalankan sebelum commit) |
| `flutter test` | Semua test |
| `flutter build windows` | Build release Windows |
| `dart run build_runner build` | Setelah ubah tabel Drift atau anotasi `@DriftDatabase` |
| `flutter pub add <pkg>` | Tambah dependency |

## Struktur Proyek

```
lib/
├── main.dart                         # Entry point: init GetIt → runApp
├── app/
│   └── app.dart                      # MaterialApp + theme
├── core/
│   ├── constants/                    # AppColors, AppTypography, AppConstants
│   ├── di/
│   │   └── injection.dart            # GetIt registrasi (initDependencies)
│   ├── services/                     # PrinterService, UpdateService, dll
│   └── theme/app_theme.dart          # lightTheme + darkTheme
├── data/
│   ├── database/
│   │   ├── app_database.dart         # DriftDatabase, migrations, koneksi
│   │   ├── app_database.g.dart       # Generated (build_runner)
│   │   └── tables/                   # Satu file per tabel (produk_table.dart, dll)
│   ├── models/                       # fromEntity / toEntity
│   └── repositories/                 # Implementasi repository
├── domain/
│   ├── entities/                     # Equatable + copyWith
│   ├── repositories/                 # Abstract interface
│   └── usecases/
└── presentation/
    ├── blocs/                        # Per-fitur (cashier/, produk/, auth/, sync/)
    ├── pages/                        # Halaman UI
    └── widgets/                      # Widget bersama
```

## Database (Drift) — 16 Tabel

Tabel didefinisikan di `lib/data/database/tables/`, diagregasi di `app_database.dart`.

**Daftar tabel (wajib ada, sinkron dengan Android):**

| Tabel | Keterangan |
|---|---|
| `UserTable` | username (nullable), password, role, nama (nullable), email (nullable), tokoId |
| `TokoTable` | nama, alamat, stokMinimumGlobal, dll |
| `KategoriTable` | nama (unique) |
| `ProdukTable` | kode, nama, hargaJual, hargaBeli, stok, stokMinimum, kategoriId (FK), deskripsi |
| `SatuanProdukTable` | produkId (FK), nama, konversi, hargaPokok, hargaJual |
| `SupplierTable` | nama, telepon, alamat |
| `SupplierProdukTable` | supplierId (FK) + produkId (FK) |
| `PelangganTable` | nama, telepon, alamat |
| `TransaksiTable` | invoiceNumber, pelangganId (FK nullable), total, bayar, kembali, status, createdAt |
| `TransaksiItemTable` | transaksiId (FK), produkId (FK), qty, hargaSatuan, subtotal |
| `PembelianTable` | invoice, supplierId (FK), total, createdAt |
| `ItemPembelianTable` | pembelianId (FK), produkId (FK), qty, hargaSatuan, subtotal, satuanId, konversi |
| `PendingPembelianTable` | supplierId (FK), total, diskonTipe, diskonPersen, diskonNominal, isPpnEnabled, ppnPercent, createdAt |
| `PendingPembelianItemTable` | pendingId (FK), produkId (FK), qty, hargaSatuan, subtotal, satuanId, konversi |
| `HutangPiutangTable` | transaksiId (FK?), supplierId/pelangganId, jumlah, status, jatuhTempo |
| `NotifikasiTable` | judul, pesan, dibaca, createdAt |
| `SyncRecordTable` | tableName, localId, uuid, tokoId, lastSyncedAt — untuk mapping UUID sync |

### Schema Version History

| Versi | Perubahan |
|---|---|
| 1→6 | Tabel awal (user, toko, kategori, produk, satuan, supplier, pelanggan, transaksi, hutang, notifikasi, dll) |
| 6→7 | Tambah `SyncRecordTable` |
| 7→8 | Tambah `SupplierProductsTable` |
| 8→9 | Tambah `TokoTable` + kolom `tokoId` di semua tabel |
| 9→10 | Tambah `isPpnEnabled` + `ppnPercent` ke `PendingPembelianTable` |
| 10→11 | — |
| 11→12 | — |
| 12→13 | Drop UNIQUE index `username`, buat `username` nullable |
| 13→17 | Tambah `satuan_id` + `konversi` ke `ItemPembelianTable` & `PendingPembelianItemTable` |

> **Catatan**: Versi 10–13 dan 14–16 mungkin ada di Android tapi belum terdokumentasi. Saat migration, lompat langsung ke versi terbaru Android.

### Konvensi Drift

- `autoIncrement()` → jangan override `primaryKey` secara manual
- Gunakan `@DriftDatabase(tables: [...])` di `app_database.dart`
- Migration via `onUpgrade` → `m.addColumn()`, `m.createTable()`, dll
- Nama data class generated bisa bentrok dengan domain entity → gunakan `hide Nama` / `as domain` di repository
- Koneksi: `LazyDatabase` → `NativeDatabase(file: 'hend_kasir.db'` di `getApplicationDocumentsDirectory()`)
- Setelah ubah tabel → `dart run build_runner build`

---

## Supabase Sync (Cloud)

**Offline-first**: Drift tetap primary, Supabase sebagai cloud backup + sync antar device.

| Komponen | Deskripsi |
|---|---|
| `SyncBloc` | Auto-sync tiap 5 menit + saat app foreground |
| `SyncRecordTable` | Mapping `(tableName, localId) ↔ uuid` untuk resolusi FK antar device |
| `SupabaseSyncService.push()` | Upload data berubah ke tabel `records` di Supabase |
| `SupabaseSyncService.pull()` | Download data device lain, resolve FK via UUID |
| Auth | **Lokal saja** — tidak pakai Supabase Auth |
| Konfigurasi | `--dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...` |
| Setup SQL | `supabase_setup_v2.sql` di root proyek |
| Sinkronisasi manual | Menu "Sinkronisasi Cloud" di Settings |

**Cloud Recovery Login**: Saat login di perangkat baru, kredensial & data toko ditarik dari Supabase, Drift di-seeding, lalu initial sync.

---

## DI (GetIt)

File: `lib/core/di/injection.dart`

```dart
final sl = GetIt.instance;

Future<void> initDependencies() async {
  // Database
  sl.registerLazySingleton(() => AppDatabase());

  // Repositori
  sl.registerLazySingleton<ProdukRepository>(() => ProdukRepositoryImpl(sl()));

  // BLoC
  sl.registerFactory(() => ProdukBloc(sl()));
}
```

Panggil `initDependencies()` di `main()` sebelum `runApp`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const HendKasirApp());
}
```

Aturan registrasi:
- **Repositori / Usecase / Service** → `registerLazySingleton`
- **BLoC** → `registerFactory` (instance baru per halaman)
- **ThemeCubit** → `registerLazySingleton` (state global)

---

## Theme

File: `lib/core/theme/app_theme.dart`

- `AppTheme.lightTheme` — light mode (default)
- `AppTheme.darkTheme` — dark mode
- `ThemeMode.system` default di desktop
- Gunakan `ThemeCubit` untuk toggle (light/dark/system), persist ke `SharedPreferences`

---

## Desktop-specific Notes

- **DISCONTINUED di Android** — Di proyek Android, Windows desktop dihentikan. Di sini kita bangun dari awal untuk Windows.
- **Barcode Scanner**: `mobile_scanner` tidak support Windows. Gunakan `TextField` manual (kompatibel USB keyboard-wedge scanner). Fungsi `showBarcodeScannerDialog(context)` di `lib/presentation/widgets/barcode_scanner_widget.dart` untuk Android fallback.
- **Keyboard Shortcuts**: Arrow Up/Down navigasi grid, Enter pindah fokus barcode↔qty.
- **Layout**: Persistent sidebar (IndexedStack), Split View 50:50 di kasir.
- **Printing**:
  - Thermal printer via HTTP ke PC Print Server (`print_server.py` — Python FastAPI + python-escpos)
  - Bluetooth printing tidak relevan di PC (USB langsung)
  - Konfigurasi: PrinterSettingsPage (tipe Network/Bluetooth, URL, ukuran kertas, ukuran font)
  - Auto-print setelah transaksi kasir jika enabled
- **Dashboard**: Ringkasan hari ini, stok menipis, update harga terakhir (via DashboardBloc).

---

## Conventions

- **Entities** extend `Equatable` + `copyWith()`
- **Repository interfaces** di `domain/repositories/`, implementasi di `data/repositories/`
- **BLoC** pakai `Bloc<Event, State>`; event di `*_event.dart`; state di `*_state.dart`
- **ProdukFormPage**: Multi-satuan dengan auto-konversi harga pokok. Saat harga pokok satuan konversi diisi, harga pokok satuan dasar otomatis dihitung ulang (`hargaPokok / konversi`).
- **Stok Minimum**: Global per toko (`toko.stokMinimumGlobal`) + per produk. Indikator merah di daftar produk jika stok ≤ minimum.
- **Loading Indicator** di semua tombol Simpan/Bayar (anti double-input).
- **Tanpa git repo** — `git init` jika perlu.
- **Package name**: `hendkasirpc`.

---

## Log Konvensi

> Setiap bug fix dan penambahan fitur WAJIB dicatat di bagian ini dengan format:
> - `### Bug: <nama>` — root cause, fix, files, date
> - `### Fitur: <nama>` — deskripsi, cara pakai, files, date

(Proyek baru — belum ada catatan di desktop.)
