import '../entities/produk.dart';

abstract class ProdukRepository {
  Future<List<Produk>> getAll();
  Future<Produk?> getById(int id);
  Future<void> insert(Produk produk);
  Future<void> update(Produk produk);
  Future<void> delete(int id);
}
