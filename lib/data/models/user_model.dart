import '../../domain/entities/user.dart';

class UserModel {
  const UserModel._();

  static User fromDb({
    required int id,
    String? username,
    required String password,
    required String role,
    String? nama,
    String? email,
    required int tokoId,
  }) {
    return User(
      id: id,
      username: username,
      password: password,
      role: role,
      nama: nama,
      email: email,
      tokoId: tokoId,
    );
  }
}
