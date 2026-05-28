import 'package:equatable/equatable.dart';

import '../../../domain/entities/pelanggan.dart';

abstract class PelangganState extends Equatable {
  const PelangganState();

  @override
  List<Object?> get props => [];
}

class PelangganInitial extends PelangganState {}

class PelangganLoading extends PelangganState {}

class PelangganLoaded extends PelangganState {
  final List<Pelanggan> list;
  const PelangganLoaded(this.list);

  @override
  List<Object?> get props => [list];
}

class PelangganError extends PelangganState {
  final String message;
  const PelangganError(this.message);

  @override
  List<Object?> get props => [message];
}
