import 'package:equatable/equatable.dart';

abstract class KategoriEvent extends Equatable {
  const KategoriEvent();

  @override
  List<Object?> get props => [];
}

class LoadKategori extends KategoriEvent {}

class AddKategori extends KategoriEvent {
  final String nama;
  const AddKategori(this.nama);

  @override
  List<Object?> get props => [nama];
}

class DeleteKategori extends KategoriEvent {
  final int id;
  const DeleteKategori(this.id);

  @override
  List<Object?> get props => [id];
}
