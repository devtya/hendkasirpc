import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/transaksi.dart';
import '../../../domain/repositories/product_repository.dart';
import '../../../domain/repositories/transaksi_repository.dart';
import 'kasir_event.dart';
import 'kasir_state.dart';

class KasirBloc extends Bloc<KasirEvent, KasirState> {
  final ProductRepository _produkRepo;
  final TransaksiRepository _transaksiRepo;

  KasirBloc(this._produkRepo, this._transaksiRepo) : super(const KasirInitial()) {
    on<ScanBarcode>(_onScan);
    on<RemoveItem>(_onRemove);
    on<Bayar>(_onBayar);
    on<ResetKasir>(_onReset);
  }

  void _onScan(ScanBarcode event, Emitter<KasirState> emit) async {
    if (state is! KasirInitial) return;
    final current = state as KasirInitial;
    final produkList = await _produkRepo.getProducts();
    final produk = produkList.where((p) => p.kode == event.barcode).toList();
    if (produk.isEmpty) return;

    final p = produk.first;
    final items = [...current.items];
    final idx = items.indexWhere((i) => i.produkId == p.id);
    if (idx >= 0) {
      items[idx] = items[idx].copyWith(qty: items[idx].qty + 1);
    } else {
      items.add(CartItem(produkId: p.id, nama: p.nama, harga: p.hargaJual));
    }
    emit(KasirInitial(items: items, jumlahBayar: current.jumlahBayar));
  }

  void _onRemove(RemoveItem event, Emitter<KasirState> emit) {
    if (state is! KasirInitial) return;
    final current = state as KasirInitial;
    final items = [...current.items]..removeAt(event.index);
    emit(KasirInitial(items: items, jumlahBayar: current.jumlahBayar));
  }

  Future<void> _onBayar(Bayar event, Emitter<KasirState> emit) async {
    if (state is! KasirInitial) return;
    final current = state as KasirInitial;
    if (current.items.isEmpty) return;
    if (event.jumlahBayar < current.total) {
      emit(const KasirError('Jumlah bayar kurang'));
      return;
    }

    try {
      final invoice = 'INV/${DateTime.now().millisecondsSinceEpoch}';
      await _transaksiRepo.insertWithItems(
        Transaksi(
          id: 0,
          invoiceNumber: invoice,
          total: current.total,
          bayar: event.jumlahBayar,
          kembali: event.jumlahBayar - current.total,
          status: 'lunas',
          createdAt: DateTime.now(),
        ),
        current.items.map((i) => TransaksiItem(
          id: 0,
          transaksiId: 0,
          produkId: i.produkId,
          qty: i.qty,
          hargaSatuan: i.harga,
          subtotal: i.subtotal,
        )).toList(),
      );
      emit(KasirSuccess(invoice, event.jumlahBayar - current.total));
    } catch (e) {
      emit(KasirError(e.toString()));
    }
  }

  void _onReset(ResetKasir event, Emitter<KasirState> emit) {
    emit(const KasirInitial());
  }
}
