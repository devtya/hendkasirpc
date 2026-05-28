import 'package:equatable/equatable.dart';

class PendingPembelian extends Equatable {
  final int id;
  final int supplierId;
  final double total;
  final String? diskonTipe;
  final double? diskonPersen;
  final double? diskonNominal;
  final bool isPpnEnabled;
  final double ppnPercent;
  final DateTime createdAt;

  const PendingPembelian({
    required this.id,
    required this.supplierId,
    required this.total,
    this.diskonTipe,
    this.diskonPersen,
    this.diskonNominal,
    this.isPpnEnabled = false,
    this.ppnPercent = 0,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, supplierId, total, isPpnEnabled];
}

class PendingPembelianItem extends Equatable {
  final int id;
  final int pendingId;
  final int produkId;
  final int qty;
  final double hargaSatuan;
  final double subtotal;
  final int? satuanId;
  final double konversi;

  const PendingPembelianItem({
    required this.id,
    required this.pendingId,
    required this.produkId,
    required this.qty,
    required this.hargaSatuan,
    required this.subtotal,
    this.satuanId,
    this.konversi = 1,
  });

  @override
  List<Object?> get props => [id, pendingId, produkId, qty];
}
