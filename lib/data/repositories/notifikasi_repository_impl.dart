import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/notifikasi.dart';
import '../../domain/repositories/notifikasi_repository.dart';

class NotifikasiRepositoryImpl implements NotifikasiRepository {
  final AppDatabase _db;

  NotifikasiRepositoryImpl(this._db);

  @override
  Future<List<Notifikasi>> getAll() async {
    final rows = await _db.select(_db.notifikasiTable).get();
    return rows.map((r) => Notifikasi(
      id: r.id,
      judul: r.judul,
      pesan: r.pesan,
      dibaca: r.dibaca,
      createdAt: r.createdAt,
    )).toList();
  }

  @override
  Future<void> markRead(int id) async {
    await (_db.update(_db.notifikasiTable)..where((t) => t.id.equals(id)))
      .write(NotifikasiTableCompanion(
        dibaca: drift.Value(true),
      ));
  }
}
