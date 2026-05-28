import 'package:equatable/equatable.dart';

class Notifikasi extends Equatable {
  final int id;
  final String judul;
  final String pesan;
  final bool dibaca;
  final DateTime createdAt;

  const Notifikasi({
    required this.id,
    required this.judul,
    required this.pesan,
    this.dibaca = false,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, judul, dibaca];
}
