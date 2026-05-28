import 'package:drift/drift.dart' as drift;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/database/app_database.dart';

class SupabaseSyncService {
  final AppDatabase _db;
  final SupabaseClient _supabase;

  SupabaseSyncService(this._db, this._supabase);

  Future<SyncResult> push() async {
    int sent = 0;
    int failed = 0;

    try {
      final kategoris = await _db.select(_db.kategoriTable).get();
      for (final r in kategoris) {
        await _upsertRecord('kategori', r.id.toString(), {
          'id': r.id,
          'nama': r.nama,
        });
        sent++;
      }
    } catch (_) { failed++; }

    try {
      final pelanggans = await _db.select(_db.pelangganTable).get();
      for (final r in pelanggans) {
        await _upsertRecord('pelanggan', r.id.toString(), {
          'id': r.id,
          'nama': r.nama,
          'telepon': r.telepon,
          'alamat': r.alamat,
        });
        sent++;
      }
    } catch (_) { failed++; }

    try {
      final suppliers = await _db.select(_db.supplierTable).get();
      for (final r in suppliers) {
        await _upsertRecord('supplier', r.id.toString(), {
          'id': r.id,
          'nama': r.nama,
          'telepon': r.telepon,
          'alamat': r.alamat,
        });
        sent++;
      }
    } catch (_) { failed++; }

    try {
      final produks = await _db.select(_db.produkTable).get();
      for (final r in produks) {
        await _upsertRecord('produk', r.id.toString(), {
          'id': r.id,
          'kode': r.kode,
          'nama': r.nama,
          'harga_jual': r.hargaJual,
          'harga_beli': r.hargaBeli,
          'stok': r.stok,
          'stok_minimum': r.stokMinimum,
          'kategori_id': r.kategoriId,
          'deskripsi': r.deskripsi,
        });
        sent++;
      }
    } catch (_) { failed++; }

    try {
      final tokos = await _db.select(_db.tokoTable).get();
      for (final r in tokos) {
        await _upsertRecord('toko', r.id.toString(), {
          'id': r.id,
          'nama': r.nama,
          'alamat': r.alamat,
          'stok_minimum_global': r.stokMinimumGlobal,
        });
        sent++;
      }
    } catch (_) { failed++; }

    try {
      final users = await _db.select(_db.userTable).get();
      for (final r in users) {
        await _upsertRecord('user', r.id.toString(), {
          'id': r.id,
          'username': r.username,
          'password': r.password,
          'role': r.role,
          'nama': r.nama,
          'email': r.email,
          'toko_id': r.tokoId,
        });
        sent++;
      }
    } catch (_) { failed++; }

    return SyncResult(sent: sent, failed: failed);
  }

  Future<void> _upsertRecord(String tableName, String localIdStr, Map<String, dynamic> data) async {
    final tokoId = 1;

    final existing = await (_db.select(_db.syncRecordTable)
      ..where((s) => s.namaTable.equals(tableName) & s.localId.equals(int.parse(localIdStr)))
    ).get();

    final uuid = existing.isNotEmpty
        ? existing.first.uuid
        : _generateUuid(tableName, localIdStr);

    if (existing.isEmpty) {
      await _db.into(_db.syncRecordTable).insert(SyncRecordTableCompanion(
        namaTable: drift.Value(tableName),
        localId: drift.Value(int.parse(localIdStr)),
        uuid: drift.Value(uuid),
        tokoId: drift.Value(tokoId),
        lastSyncedAt: drift.Value(DateTime.now()),
      ));
    }

    await _supabase.from('records').upsert({
      'uuid': uuid,
      'table_name': tableName,
      'record_data': data,
      'toko_id': tokoId,
      'updated_at': DateTime.now().toIso8601String(),
    }, onConflict: 'uuid');
  }

  Future<SyncResult> pull() async {
    int received = 0;
    int failed = 0;

    try {
      final records = await _supabase
          .from('records')
          .select()
          .eq('toko_id', 1)
          .order('updated_at', ascending: false);

      for (final rec in records) {
        try {
          final tableName = rec['table_name'] as String;
          final uuid = rec['uuid'] as String;

          final existingSync = await (_db.select(_db.syncRecordTable)
            ..where((s) => s.uuid.equals(uuid))
          ).get();
          if (existingSync.isNotEmpty) continue;

          final data = rec['record_data'] as Map<String, dynamic>;
          final localId = await _insertLocal(tableName, data);
          if (localId > 0) {
            await _db.into(_db.syncRecordTable).insert(SyncRecordTableCompanion(
              namaTable: drift.Value(tableName),
              localId: drift.Value(localId),
              uuid: drift.Value(uuid),
              tokoId: drift.Value(1),
              lastSyncedAt: drift.Value(DateTime.now()),
            ));
            received++;
          }
        } catch (_) {
          failed++;
        }
      }
    } catch (_) {
      failed++;
    }

    return SyncResult(sent: received, failed: failed);
  }

  Future<int> _insertLocal(String tableName, Map<String, dynamic> data) async {
    final now = DateTime.now();
    try {
      switch (tableName) {
        case 'kategori':
          return await _db.into(_db.kategoriTable).insert(KategoriTableCompanion(
            nama: drift.Value(data['nama'] as String),
            createdAt: drift.Value(now),
            updatedAt: drift.Value(now),
          ));
        case 'pelanggan':
          return await _db.into(_db.pelangganTable).insert(PelangganTableCompanion(
            nama: drift.Value(data['nama'] as String),
            telepon: drift.Value(data['telepon'] as String?),
            alamat: drift.Value(data['alamat'] as String?),
            createdAt: drift.Value(now),
            updatedAt: drift.Value(now),
          ));
        case 'supplier':
          return await _db.into(_db.supplierTable).insert(SupplierTableCompanion(
            nama: drift.Value(data['nama'] as String),
            telepon: drift.Value(data['telepon'] as String?),
            alamat: drift.Value(data['alamat'] as String?),
            createdAt: drift.Value(now),
            updatedAt: drift.Value(now),
          ));
        case 'produk':
          return await _db.into(_db.produkTable).insert(ProdukTableCompanion(
            kode: drift.Value(data['kode'] as String),
            nama: drift.Value(data['nama'] as String),
            hargaJual: drift.Value((data['harga_jual'] as num).toDouble()),
            hargaBeli: drift.Value((data['harga_beli'] as num).toDouble()),
            stok: drift.Value((data['stok'] as num).toInt()),
            stokMinimum: drift.Value((data['stok_minimum'] as num).toInt()),
            kategoriId: drift.Value((data['kategori_id'] as num).toInt()),
            deskripsi: drift.Value(data['deskripsi'] as String?),
            createdAt: drift.Value(now),
            updatedAt: drift.Value(now),
          ));
        case 'toko':
          return await _db.into(_db.tokoTable).insert(TokoTableCompanion(
            nama: drift.Value(data['nama'] as String),
            alamat: drift.Value(data['alamat'] as String?),
            stokMinimumGlobal: drift.Value((data['stok_minimum_global'] as num).toInt()),
            createdAt: drift.Value(now),
            updatedAt: drift.Value(now),
          ));
        case 'user':
          return await _db.into(_db.userTable).insert(UserTableCompanion(
            username: drift.Value(data['username'] as String?),
            password: drift.Value(data['password'] as String),
            role: drift.Value(data['role'] as String),
            nama: drift.Value(data['nama'] as String?),
            email: drift.Value(data['email'] as String?),
            tokoId: drift.Value((data['toko_id'] as num).toInt()),
          ));
        default:
          return 0;
      }
    } catch (_) {
      return 0;
    }
  }

  String _generateUuid(String tableName, String localId) {
    return '${tableName}_${localId}_${DateTime.now().millisecondsSinceEpoch}';
  }

  Future<SyncResult> syncAll() async {
    final pushResult = await push();
    final pullResult = await pull();
    return SyncResult(
      sent: pushResult.sent,
      failed: pushResult.failed + pullResult.failed,
    );
  }
}

class SyncResult {
  final int sent;
  final int failed;

  const SyncResult({required this.sent, this.failed = 0});

  bool get hasError => failed > 0;
}
