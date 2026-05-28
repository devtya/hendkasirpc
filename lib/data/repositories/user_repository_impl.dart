import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final AppDatabase _db;

  UserRepositoryImpl(this._db);

  @override
  Future<List<User>> getAll() async {
    final rows = await _db.select(_db.userTable).get();
    return rows.map((r) => User(
      id: r.id,
      username: r.username,
      password: r.password,
      role: r.role,
      nama: r.nama,
      email: r.email,
      tokoId: r.tokoId,
    )).toList();
  }

  @override
  Future<void> create(User user) async {
    await _db.into(_db.userTable).insert(UserTableCompanion(
      username: drift.Value(user.username),
      password: drift.Value(user.password),
      role: drift.Value(user.role),
      nama: drift.Value(user.nama),
      email: drift.Value(user.email),
      tokoId: drift.Value(user.tokoId),
    ));
  }

  @override
  Future<void> update(User user) async {
    await (_db.update(_db.userTable)..where((t) => t.id.equals(user.id)))
      .write(UserTableCompanion(
        username: drift.Value(user.username),
        password: drift.Value(user.password),
        role: drift.Value(user.role),
        nama: drift.Value(user.nama),
        email: drift.Value(user.email),
        tokoId: drift.Value(user.tokoId),
      ));
  }

  @override
  Future<void> delete(int id) async {
    await (_db.delete(_db.userTable)..where((t) => t.id.equals(id))).go();
  }
}
