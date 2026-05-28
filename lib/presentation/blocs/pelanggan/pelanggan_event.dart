import 'package:equatable/equatable.dart';

abstract class PelangganEvent extends Equatable {
  const PelangganEvent();

  @override
  List<Object?> get props => [];
}

class LoadPelanggan extends PelangganEvent {}

class AddPelanggan extends PelangganEvent {
  final String nama;
  final String? telepon;
  final String? alamat;
  const AddPelanggan(this.nama, {this.telepon, this.alamat});

  @override
  List<Object?> get props => [nama, telepon, alamat];
}

class DeletePelanggan extends PelangganEvent {
  final int id;
  const DeletePelanggan(this.id);

  @override
  List<Object?> get props => [id];
}
