import 'package:equatable/equatable.dart';

import '../../../domain/entities/pembelian.dart';
import '../../../domain/entities/pending_pembelian.dart';

abstract class PembelianState extends Equatable {
  const PembelianState();

  @override
  List<Object?> get props => [];
}

class PembelianInitial extends PembelianState {}

class PembelianLoading extends PembelianState {}

class PembelianLoaded extends PembelianState {
  final List<Pembelian> list;
  final List<PendingPembelian> pendingList;

  const PembelianLoaded(this.list, this.pendingList);

  @override
  List<Object?> get props => [list, pendingList];
}

class PembelianError extends PembelianState {
  final String message;
  const PembelianError(this.message);

  @override
  List<Object?> get props => [message];
}
