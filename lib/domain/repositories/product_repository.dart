import '../entities/produk.dart';

abstract class ProductRepository {
  Future<List<Produk>> getProducts();
  Future<void> addProduct(Produk product);
}
