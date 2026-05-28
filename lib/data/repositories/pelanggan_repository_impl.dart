import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/pelanggan.dart';
import '../../domain/repositories/pelanggan_repository.dart';

class PelangganRepositoryImpl implements PelangganRepository {
  final AppDatabase _db;

  PelangganRepositoryImpl(this._db);

  @override
  Future<List<Pelanggan>> getAll() async {
    final rows = await _db.select(_db.pelangganTable).get();
    return rows.map((r) => Pelanggan(
      id: r.id,
      nama: r.nama,
      telepon: r.telepon,
      alamat: r.alamat,
      createdAt: r.createdAt,
      updatedAt: r.updatedAt,
    )).toList();
  }

  @override
  Future<void> insert(Pelanggan pelanggan) async {
    await _db.into(_db.pelangganTable).insert(PelangganTableCompanion(
      nama: drift.Value(pelanggan.nama),
      telepon: drift.Value(pelanggan.telepon),
      alamat: drift.Value(pelanggan.alamat),
      createdAt: drift.Value(pelanggan.createdAt),
      updatedAt: drift.Value(pelanggan.updatedAt),
    ));
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.pelangganTable)..where((t) => t.id.equals(id))).go();
  }
}
