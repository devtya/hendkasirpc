import 'package:equatable/equatable.dart';

import '../../../domain/entities/supplier.dart';

abstract class SupplierState extends Equatable {
  const SupplierState();

  @override
  List<Object?> get props => [];
}

class SupplierInitial extends SupplierState {}

class SupplierLoading extends SupplierState {}

class SupplierLoaded extends SupplierState {
  final List<Supplier> list;
  const SupplierLoaded(this.list);

  @override
  List<Object?> get props => [list];
}

class SupplierError extends SupplierState {
  final String message;
  const SupplierError(this.message);

  @override
  List<Object?> get props => [message];
}
