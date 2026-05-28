import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/pending_pembelian.dart';
import '../../domain/repositories/pending_pembelian_repository.dart';

class PendingPembelianRepositoryImpl implements PendingPembelianRepository {
  final AppDatabase _db;

  PendingPembelianRepositoryImpl(this._db);

  @override
  Future<List<PendingPembelian>> getAllPending() async {
    final rows = await _db.select(_db.pendingPembelianTable).get();
    return rows.map((r) => PendingPembelian(
      id: r.id,
      supplierId: r.supplierId,
      total: r.total,
      diskonTipe: r.diskonTipe,
      diskonPersen: r.diskonPersen,
      diskonNominal: r.diskonNominal,
      isPpnEnabled: r.isPpnEnabled,
      ppnPercent: r.ppnPercent,
      createdAt: r.createdAt,
    )).toList();
  }

  @override
  Future<void> savePending(PendingPembelian pending) async {
    await _db.into(_db.pendingPembelianTable).insert(PendingPembelianTableCompanion(
      supplierId: drift.Value(pending.supplierId),
      total: drift.Value(pending.total),
      diskonTipe: drift.Value(pending.diskonTipe),
      diskonPersen: drift.Value(pending.diskonPersen),
      diskonNominal: drift.Value(pending.diskonNominal),
      isPpnEnabled: drift.Value(pending.isPpnEnabled),
      ppnPercent: drift.Value(pending.ppnPercent),
      createdAt: drift.Value(pending.createdAt),
    ));
  }

  @override
  Future<void> deletePending(int id) async {
    await (_db.delete(_db.pendingPembelianTable)..where((t) => t.id.equals(id))).go();
  }
}
