import 'package:equatable/equatable.dart';

class SatuanProduk extends Equatable {
  final int id;
  final int produkId;
  final String nama;
  final double konversi;
  final double hargaPokok;
  final double hargaJual;

  const SatuanProduk({
    required this.id,
    required this.produkId,
    required this.nama,
    this.konversi = 1,
    this.hargaPokok = 0,
    this.hargaJual = 0,
  });

  @override
  List<Object?> get props => [id, produkId, nama, konversi];
}
