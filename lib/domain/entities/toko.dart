import 'package:equatable/equatable.dart';

class Toko extends Equatable {
  final int id;
  final String nama;
  final String? alamat;
  final int stokMinimumGlobal;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Toko({
    required this.id,
    required this.nama,
    this.alamat,
    this.stokMinimumGlobal = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  Toko copyWith({
    int? id,
    String? nama,
    String? alamat,
    int? stokMinimumGlobal,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Toko(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      alamat: alamat ?? this.alamat,
      stokMinimumGlobal: stokMinimumGlobal ?? this.stokMinimumGlobal,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, nama];
}
