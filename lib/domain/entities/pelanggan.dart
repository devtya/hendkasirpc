import 'package:equatable/equatable.dart';

class Pelanggan extends Equatable {
  final int id;
  final String nama;
  final String? telepon;
  final String? alamat;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Pelanggan({
    required this.id,
    required this.nama,
    this.telepon,
    this.alamat,
    required this.createdAt,
    required this.updatedAt,
  });

  Pelanggan copyWith({
    int? id,
    String? nama,
    String? telepon,
    String? alamat,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Pelanggan(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      telepon: telepon ?? this.telepon,
      alamat: alamat ?? this.alamat,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, nama];
}
