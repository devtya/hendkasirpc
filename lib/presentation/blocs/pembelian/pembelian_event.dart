import 'package:equatable/equatable.dart';

abstract class PembelianEvent extends Equatable {
  const PembelianEvent();

  @override
  List<Object?> get props => [];
}

class LoadPembelian extends PembelianEvent {}

class LoadPembelianPending extends PembelianEvent {}

class SimpanPembelian extends PembelianEvent {
  final int pendingId;
  const SimpanPembelian(this.pendingId);

  @override
  List<Object?> get props => [pendingId];
}

class HapusPembelianPending extends PembelianEvent {
  final int pendingId;
  const HapusPembelianPending(this.pendingId);

  @override
  List<Object?> get props => [pendingId];
}
