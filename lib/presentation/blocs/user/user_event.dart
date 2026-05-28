import 'package:equatable/equatable.dart';

import '../../../domain/entities/user.dart';

abstract class UserEvent extends Equatable {
  const UserEvent();

  @override
  List<Object?> get props => [];
}

class LoadUsers extends UserEvent {}

class CreateUser extends UserEvent {
  final String? username;
  final String password;
  final String role;
  final String? nama;
  final String? email;
  final int tokoId;

  const CreateUser({
    this.username,
    required this.password,
    required this.role,
    this.nama,
    this.email,
    this.tokoId = 1,
  });

  @override
  List<Object?> get props => [username, password, role, nama, email, tokoId];
}

class UpdateUser extends UserEvent {
  final User user;
  const UpdateUser(this.user);

  @override
  List<Object?> get props => [user];
}

class DeleteUser extends UserEvent {
  final int id;
  const DeleteUser(this.id);

  @override
  List<Object?> get props => [id];
}
