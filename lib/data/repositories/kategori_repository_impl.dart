import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/kategori.dart';
import '../../domain/repositories/kategori_repository.dart';

class KategoriRepositoryImpl implements KategoriRepository {
  final AppDatabase _db;

  KategoriRepositoryImpl(this._db);

  @override
  Future<List<Kategori>> getAll() async {
    final rows = await _db.select(_db.kategoriTable).get();
    return rows.map((r) => Kategori(
      id: r.id,
      nama: r.nama,
      createdAt: r.createdAt,
      updatedAt: r.updatedAt,
    )).toList();
  }

  @override
  Future<void> insert(Kategori kategori) async {
    await _db.into(_db.kategoriTable).insert(KategoriTableCompanion(
      nama: drift.Value(kategori.nama),
      createdAt: drift.Value(kategori.createdAt),
      updatedAt: drift.Value(kategori.updatedAt),
    ));
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.kategoriTable)..where((t) => t.id.equals(id))).go();
  }
}
