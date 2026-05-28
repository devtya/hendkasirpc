import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/supplier.dart';
import '../../domain/repositories/supplier_repository.dart';

class SupplierRepositoryImpl implements SupplierRepository {
  final AppDatabase _db;

  SupplierRepositoryImpl(this._db);

  @override
  Future<List<Supplier>> getAll() async {
    final rows = await _db.select(_db.supplierTable).get();
    return rows.map((r) => Supplier(
      id: r.id,
      nama: r.nama,
      telepon: r.telepon,
      alamat: r.alamat,
      createdAt: r.createdAt,
      updatedAt: r.updatedAt,
    )).toList();
  }

  @override
  Future<void> insert(Supplier supplier) async {
    await _db.into(_db.supplierTable).insert(SupplierTableCompanion(
      nama: drift.Value(supplier.nama),
      telepon: drift.Value(supplier.telepon),
      alamat: drift.Value(supplier.alamat),
      createdAt: drift.Value(supplier.createdAt),
      updatedAt: drift.Value(supplier.updatedAt),
    ));
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.supplierTable)..where((t) => t.id.equals(id))).go();
  }
}
