import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/pelanggan.dart';
import '../../../domain/repositories/pelanggan_repository.dart';
import 'pelanggan_event.dart';
import 'pelanggan_state.dart';

class PelangganBloc extends Bloc<PelangganEvent, PelangganState> {
  final PelangganRepository _repo;

  PelangganBloc(this._repo) : super(PelangganInitial()) {
    on<LoadPelanggan>(_onLoad);
    on<AddPelanggan>(_onAdd);
    on<DeletePelanggan>(_onDelete);
  }

  Future<void> _onLoad(LoadPelanggan event, Emitter<PelangganState> emit) async {
    emit(PelangganLoading());
    try {
      final list = await _repo.getAll();
      emit(PelangganLoaded(list));
    } catch (e) {
      emit(PelangganError(e.toString()));
    }
  }

  Future<void> _onAdd(AddPelanggan event, Emitter<PelangganState> emit) async {
    try {
      await _repo.insert(Pelanggan(
        id: 0,
        nama: event.nama,
        telepon: event.telepon,
        alamat: event.alamat,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ));
      add(LoadPelanggan());
    } catch (e) {
      emit(PelangganError(e.toString()));
    }
  }

  Future<void> _onDelete(DeletePelanggan event, Emitter<PelangganState> emit) async {
    try {
      await _repo.delete(event.id);
      add(LoadPelanggan());
    } catch (e) {
      emit(PelangganError(e.toString()));
    }
  }
}
