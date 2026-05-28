import '../entities/hutang_piutang.dart';

abstract class HutangRepository {
  Future<List<HutangPiutang>> getAll();
  Future<void> updateStatus(int id, String status);
}
