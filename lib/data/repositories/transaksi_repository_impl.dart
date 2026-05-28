import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/transaksi.dart';
import '../../domain/repositories/transaksi_repository.dart';

class TransaksiRepositoryImpl implements TransaksiRepository {
  final AppDatabase _db;

  TransaksiRepositoryImpl(this._db);

  @override
  Future<List<Transaksi>> getAll() async {
    final rows = await _db.select(_db.transaksiTable).get();
    return rows.map((r) => Transaksi(
      id: r.id,
      invoiceNumber: r.invoiceNumber,
      pelangganId: r.pelangganId,
      total: r.total,
      bayar: r.bayar,
      kembali: r.kembali,
      status: r.status,
      createdAt: r.createdAt,
    )).toList();
  }

  @override
  Future<void> insert(Transaksi transaksi) async {
    await _db.into(_db.transaksiTable).insert(TransaksiTableCompanion(
      invoiceNumber: drift.Value(transaksi.invoiceNumber),
      pelangganId: drift.Value(transaksi.pelangganId),
      total: drift.Value(transaksi.total),
      bayar: drift.Value(transaksi.bayar),
      kembali: drift.Value(transaksi.kembali),
      status: drift.Value(transaksi.status),
      createdAt: drift.Value(transaksi.createdAt),
    ));
  }

  @override
  Future<int> insertWithItems(Transaksi transaksi, List<TransaksiItem> items) async {
    final id = await _db.into(_db.transaksiTable).insert(TransaksiTableCompanion(
      invoiceNumber: drift.Value(transaksi.invoiceNumber),
      pelangganId: drift.Value(transaksi.pelangganId),
      total: drift.Value(transaksi.total),
      bayar: drift.Value(transaksi.bayar),
      kembali: drift.Value(transaksi.kembali),
      status: drift.Value(transaksi.status),
      createdAt: drift.Value(transaksi.createdAt),
    ));

    for (final item in items) {
      await _db.into(_db.transaksiItemTable).insert(TransaksiItemTableCompanion(
        transaksiId: drift.Value(id),
        produkId: drift.Value(item.produkId),
        qty: drift.Value(item.qty),
        hargaSatuan: drift.Value(item.hargaSatuan),
        subtotal: drift.Value(item.subtotal),
      ));
    }

    return id;
  }
}
