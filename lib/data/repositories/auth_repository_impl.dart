import 'dart:convert';

import 'package:drift/drift.dart' as drift;
import 'package:shared_preferences/shared_preferences.dart';

import '../database/app_database.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AppDatabase _db;

  AuthRepositoryImpl(this._db);

  static const _sessionKey = 'user_session';

  @override
  Future<User> login(String identifier, String password) async {
    final rows = await (_db.select(_db.userTable)
          ..where((u) => u.email.equals(identifier) | u.username.equals(identifier)))
        .get();

    if (rows.isEmpty) throw Exception('Akun tidak ditemukan');
    final row = rows.first;
    if (row.password != password) throw Exception('Password salah');

    final user = User(
      id: row.id,
      username: row.username,
      password: row.password,
      role: row.role,
      nama: row.nama,
      email: row.email,
      tokoId: row.tokoId,
    );
    await saveSession(user);
    return user;
  }

  @override
  Future<User> register(String email, String password, String nama, String role) async {
    final existing = await (_db.select(_db.userTable)
          ..where((u) => u.email.equals(email)))
        .get();
    if (existing.isNotEmpty) throw Exception('Email sudah terdaftar');

    final username = email.split('@').first;
    final existingUsername = await (_db.select(_db.userTable)
          ..where((u) => u.username.equals(username)))
        .get();
    final finalUsername = existingUsername.isNotEmpty
        ? '$username${DateTime.now().millisecondsSinceEpoch}'
        : username;

    final id = await _db.into(_db.userTable).insert(UserTableCompanion(
          username: drift.Value(finalUsername),
          password: drift.Value(password),
          role: drift.Value(role),
          nama: drift.Value(nama),
          email: drift.Value(email),
          tokoId: drift.Value(1),
        ));

    final user = User(
      id: id,
      username: finalUsername,
      password: password,
      role: role,
      nama: nama,
      email: email,
      tokoId: 1,
    );
    await saveSession(user);
    return user;
  }

  @override
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_sessionKey);
  }

  @override
  Future<User?> getSession() async {
    final prefs = await SharedPreferences.getInstance();
    final json = prefs.getString(_sessionKey);
    if (json == null) return null;
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;
      return User(
        id: map['id'] as int,
        username: map['username'] as String?,
        password: map['password'] as String,
        role: map['role'] as String,
        nama: map['nama'] as String?,
        email: map['email'] as String?,
        tokoId: map['tokoId'] as int,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveSession(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionKey, jsonEncode({
      'id': user.id,
      'username': user.username,
      'password': user.password,
      'role': user.role,
      'nama': user.nama,
      'email': user.email,
      'tokoId': user.tokoId,
    }));
  }
}
