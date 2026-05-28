import 'package:equatable/equatable.dart';

class Produk extends Equatable {
  final int id;
  final String kode;
  final String nama;
  final double hargaJual;
  final double hargaBeli;
  final int stok;
  final int? stokMinimum;
  final int? kategoriId;
  final String? deskripsi;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Produk({
    required this.id,
    required this.kode,
    required this.nama,
    required this.hargaJual,
    this.hargaBeli = 0,
    required this.stok,
    this.stokMinimum,
    this.kategoriId,
    this.deskripsi,
    required this.createdAt,
    required this.updatedAt,
  });

  Produk copyWith({
    int? id,
    String? kode,
    String? nama,
    double? hargaJual,
    double? hargaBeli,
    int? stok,
    int? stokMinimum,
    int? kategoriId,
    String? deskripsi,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Produk(
      id: id ?? this.id,
      kode: kode ?? this.kode,
      nama: nama ?? this.nama,
      hargaJual: hargaJual ?? this.hargaJual,
      hargaBeli: hargaBeli ?? this.hargaBeli,
      stok: stok ?? this.stok,
      stokMinimum: stokMinimum ?? this.stokMinimum,
      kategoriId: kategoriId ?? this.kategoriId,
      deskripsi: deskripsi ?? this.deskripsi,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props =>
      [id, kode, nama, hargaJual, hargaBeli, stok, stokMinimum, kategoriId, deskripsi, createdAt, updatedAt];
}
