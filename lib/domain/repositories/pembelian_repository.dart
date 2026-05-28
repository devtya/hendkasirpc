import '../entities/pembelian.dart';

abstract class PembelianRepository {
  Future<List<Pembelian>> getAll();
  Future<void> insert(Pembelian pembelian);
}
