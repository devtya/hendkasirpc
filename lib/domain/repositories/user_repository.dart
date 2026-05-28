import '../entities/user.dart';

abstract class UserRepository {
  Future<List<User>> getAll();
  Future<void> create(User user);
  Future<void> update(User user);
  Future<void> delete(int id);
}
