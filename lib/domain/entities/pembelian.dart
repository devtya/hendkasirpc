import 'package:equatable/equatable.dart';

class Pembelian extends Equatable {
  final int id;
  final String invoice;
  final int supplierId;
  final double total;
  final DateTime createdAt;

  const Pembelian({
    required this.id,
    required this.invoice,
    required this.supplierId,
    required this.total,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, invoice, total];
}

class ItemPembelian extends Equatable {
  final int id;
  final int pembelianId;
  final int produkId;
  final int qty;
  final double hargaSatuan;
  final double subtotal;
  final int? satuanId;
  final double konversi;

  const ItemPembelian({
    required this.id,
    required this.pembelianId,
    required this.produkId,
    required this.qty,
    required this.hargaSatuan,
    required this.subtotal,
    this.satuanId,
    this.konversi = 1,
  });

  @override
  List<Object?> get props => [id, pembelianId, produkId, qty];
}
