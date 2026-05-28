import '../entities/produk.dart';
import '../repositories/product_repository.dart';

class GetProducts {
  final ProductRepository _repository;

  GetProducts(this._repository);

  Future<List<Produk>> call() => _repository.getProducts();
}
