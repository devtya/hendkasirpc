import '../entities/user.dart';

abstract class AuthRepository {
  Future<User> login(String identifier, String password);
  Future<User> register(String email, String password, String nama, String role);
  Future<void> logout();
  Future<User?> getSession();
  Future<void> saveSession(User user);
}
