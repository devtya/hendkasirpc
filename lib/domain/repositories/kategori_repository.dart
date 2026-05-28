import '../entities/kategori.dart';

abstract class KategoriRepository {
  Future<List<Kategori>> getAll();
  Future<void> insert(Kategori kategori);
  Future<void> delete(int id);
}
