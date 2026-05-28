import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repositories/pembelian_repository.dart';
import '../../../domain/repositories/pending_pembelian_repository.dart';
import 'pembelian_event.dart';
import 'pembelian_state.dart';

class PembelianBloc extends Bloc<PembelianEvent, PembelianState> {
  final PembelianRepository _repo;
  final PendingPembelianRepository _pendingRepo;

  PembelianBloc(this._repo, this._pendingRepo) : super(PembelianInitial()) {
    on<LoadPembelian>(_onLoad);
    on<LoadPembelianPending>(_onLoadPending);
    on<SimpanPembelian>(_onSimpan);
    on<HapusPembelianPending>(_onHapusPending);
  }

  Future<void> _onLoad(LoadPembelian event, Emitter<PembelianState> emit) async {
    emit(PembelianLoading());
    try {
      final list = await _repo.getAll();
      final pendingList = await _pendingRepo.getAllPending();
      emit(PembelianLoaded(list, pendingList));
    } catch (e) {
      emit(PembelianError(e.toString()));
    }
  }

  Future<void> _onLoadPending(LoadPembelianPending event, Emitter<PembelianState> emit) async {
    try {
      final pendingList = await _pendingRepo.getAllPending();
      if (state is PembelianLoaded) {
        final s = state as PembelianLoaded;
        emit(PembelianLoaded(s.list, pendingList));
      }
    } catch (e) {
      emit(PembelianError(e.toString()));
    }
  }

  Future<void> _onSimpan(SimpanPembelian event, Emitter<PembelianState> emit) async {
    try {
      add(LoadPembelian());
    } catch (e) {
      emit(PembelianError(e.toString()));
    }
  }

  Future<void> _onHapusPending(HapusPembelianPending event, Emitter<PembelianState> emit) async {
    try {
      await _pendingRepo.deletePending(event.pendingId);
      add(LoadPembelian());
    } catch (e) {
      emit(PembelianError(e.toString()));
    }
  }
}
