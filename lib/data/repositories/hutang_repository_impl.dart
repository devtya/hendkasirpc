import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/hutang_piutang.dart';
import '../../domain/repositories/hutang_repository.dart';

class HutangRepositoryImpl implements HutangRepository {
  final AppDatabase _db;

  HutangRepositoryImpl(this._db);

  @override
  Future<List<HutangPiutang>> getAll() async {
    final rows = await _db.select(_db.hutangPiutangTable).get();
    return rows.map((r) => HutangPiutang(
      id: r.id,
      transaksiId: r.transaksiId,
      supplierId: r.supplierId,
      pelangganId: r.pelangganId,
      jumlah: r.jumlah,
      status: r.status,
      jatuhTempo: r.jatuhTempo,
      createdAt: r.createdAt,
    )).toList();
  }

  @override
  Future<void> updateStatus(int id, String status) async {
    await (_db.update(_db.hutangPiutangTable)..where((t) => t.id.equals(id)))
      .write(HutangPiutangTableCompanion(
        status: drift.Value(status),
      ));
  }
}
