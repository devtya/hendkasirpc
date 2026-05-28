import 'package:equatable/equatable.dart';

abstract class SupplierEvent extends Equatable {
  const SupplierEvent();

  @override
  List<Object?> get props => [];
}

class LoadSupplier extends SupplierEvent {}

class AddSupplier extends SupplierEvent {
  final String nama;
  final String? telepon;
  final String? alamat;
  const AddSupplier(this.nama, {this.telepon, this.alamat});

  @override
  List<Object?> get props => [nama, telepon, alamat];
}

class DeleteSupplier extends SupplierEvent {
  final int id;
  const DeleteSupplier(this.id);

  @override
  List<Object?> get props => [id];
}
