import '../entities/pending_pembelian.dart';

abstract class PendingPembelianRepository {
  Future<List<PendingPembelian>> getAllPending();
  Future<void> savePending(PendingPembelian pending);
  Future<void> deletePending(int id);
}
