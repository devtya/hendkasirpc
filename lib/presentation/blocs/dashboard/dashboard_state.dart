import 'package:equatable/equatable.dart';

import '../../../domain/entities/produk.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final double totalPenjualan;
  final int totalTransaksi;
  final int totalProdukTerjual;
  final List<Produk> stokMenipis;

  const DashboardLoaded({
    this.totalPenjualan = 0,
    this.totalTransaksi = 0,
    this.totalProdukTerjual = 0,
    this.stokMenipis = const [],
  });

  @override
  List<Object?> get props => [totalPenjualan, totalTransaksi, totalProdukTerjual, stokMenipis];
}

class DashboardError extends DashboardState {
  final String message;
  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
