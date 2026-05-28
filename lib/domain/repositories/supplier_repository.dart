import '../entities/supplier.dart';

abstract class SupplierRepository {
  Future<List<Supplier>> getAll();
  Future<void> insert(Supplier supplier);
  Future<void> delete(int id);
}
