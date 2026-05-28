import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repositories/product_repository.dart';
import '../../../domain/repositories/transaksi_repository.dart';
import 'dashboard_event.dart';
import 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final ProductRepository _produkRepo;
  final TransaksiRepository _transaksiRepo;

  DashboardBloc(this._produkRepo, this._transaksiRepo) : super(DashboardInitial()) {
    on<LoadDashboard>(_onLoad);
  }

  Future<void> _onLoad(LoadDashboard event, Emitter<DashboardState> emit) async {
    emit(DashboardLoading());
    try {
      final produk = await _produkRepo.getProducts();
      final transaksi = await _transaksiRepo.getAll();

      final stokMenipis = produk.where((p) {
        if (p.stokMinimum != null) return p.stok <= p.stokMinimum!;
        return false;
      }).toList();

      final totalPenjualan = transaksi.fold<double>(0, (sum, t) => sum + t.total);

      emit(DashboardLoaded(
        totalPenjualan: totalPenjualan,
        totalTransaksi: transaksi.length,
        totalProdukTerjual: 0,
        stokMenipis: stokMenipis,
      ));
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }
}
