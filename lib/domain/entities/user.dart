import 'package:equatable/equatable.dart';

class User extends Equatable {
  final int id;
  final String? username;
  final String password;
  final String role;
  final String? nama;
  final String? email;
  final int tokoId;

  const User({
    required this.id,
    this.username,
    required this.password,
    required this.role,
    this.nama,
    this.email,
    required this.tokoId,
  });

  bool get isOwner => role == 'owner';
  bool get isAdmin => role == 'owner' || role == 'admin';

  User copyWith({
    int? id,
    String? username,
    String? password,
    String? role,
    String? nama,
    String? email,
    int? tokoId,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      password: password ?? this.password,
      role: role ?? this.role,
      nama: nama ?? this.nama,
      email: email ?? this.email,
      tokoId: tokoId ?? this.tokoId,
    );
  }

  @override
  List<Object?> get props => [id, username, password, role, nama, email, tokoId];
}
