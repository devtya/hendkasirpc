import '../entities/transaksi.dart';

abstract class TransaksiRepository {
  Future<List<Transaksi>> getAll();
  Future<void> insert(Transaksi transaksi);
  Future<int> insertWithItems(Transaksi transaksi, List<TransaksiItem> items);
}
