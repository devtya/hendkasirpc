import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/pembelian.dart';
import '../../domain/repositories/pembelian_repository.dart';

class PembelianRepositoryImpl implements PembelianRepository {
  final AppDatabase _db;

  PembelianRepositoryImpl(this._db);

  @override
  Future<List<Pembelian>> getAll() async {
    final rows = await _db.select(_db.pembelianTable).get();
    return rows.map((r) => Pembelian(
      id: r.id,
      invoice: r.invoice,
      supplierId: r.supplierId,
      total: r.total,
      createdAt: r.createdAt,
    )).toList();
  }

  @override
  Future<void> insert(Pembelian pembelian) async {
    await _db.into(_db.pembelianTable).insert(PembelianTableCompanion(
      invoice: drift.Value(pembelian.invoice),
      supplierId: drift.Value(pembelian.supplierId),
      total: drift.Value(pembelian.total),
      createdAt: drift.Value(pembelian.createdAt),
    ));
  }
}
