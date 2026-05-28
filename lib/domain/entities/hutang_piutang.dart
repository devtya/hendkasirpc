import 'package:equatable/equatable.dart';

class HutangPiutang extends Equatable {
  final int id;
  final int? transaksiId;
  final int? supplierId;
  final int? pelangganId;
  final double jumlah;
  final String status;
  final DateTime? jatuhTempo;
  final DateTime createdAt;

  const HutangPiutang({
    required this.id,
    this.transaksiId,
    this.supplierId,
    this.pelangganId,
    required this.jumlah,
    this.status = 'hutang',
    this.jatuhTempo,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, jumlah, status];
}
