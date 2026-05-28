import 'package:equatable/equatable.dart';

class Transaksi extends Equatable {
  final int id;
  final String invoiceNumber;
  final int? pelangganId;
  final double total;
  final double bayar;
  final double kembali;
  final String status;
  final DateTime createdAt;

  const Transaksi({
    required this.id,
    required this.invoiceNumber,
    this.pelangganId,
    required this.total,
    required this.bayar,
    required this.kembali,
    this.status = 'lunas',
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, invoiceNumber, total, status];
}

class TransaksiItem extends Equatable {
  final int id;
  final int transaksiId;
  final int produkId;
  final int qty;
  final double hargaSatuan;
  final double subtotal;

  const TransaksiItem({
    required this.id,
    required this.transaksiId,
    required this.produkId,
    required this.qty,
    required this.hargaSatuan,
    required this.subtotal,
  });

  @override
  List<Object?> get props => [id, transaksiId, produkId, qty];
}
