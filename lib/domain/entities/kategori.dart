import 'package:equatable/equatable.dart';

class Kategori extends Equatable {
  final int id;
  final String nama;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Kategori({
    required this.id,
    required this.nama,
    required this.createdAt,
    required this.updatedAt,
  });

  Kategori copyWith({
    int? id,
    String? nama,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Kategori(
      id: id ?? this.id,
      nama: nama ?? this.nama,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [id, nama];
}
