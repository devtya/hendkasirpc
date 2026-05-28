import '../entities/pelanggan.dart';

abstract class PelangganRepository {
  Future<List<Pelanggan>> getAll();
  Future<void> insert(Pelanggan pelanggan);
  Future<void> delete(int id);
}
