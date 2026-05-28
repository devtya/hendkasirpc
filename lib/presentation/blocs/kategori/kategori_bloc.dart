import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/kategori.dart';
import '../../../domain/repositories/kategori_repository.dart';
import 'kategori_event.dart';
import 'kategori_state.dart';

class KategoriBloc extends Bloc<KategoriEvent, KategoriState> {
  final KategoriRepository _repo;

  KategoriBloc(this._repo) : super(KategoriInitial()) {
    on<LoadKategori>(_onLoad);
    on<AddKategori>(_onAdd);
    on<DeleteKategori>(_onDelete);
  }

  Future<void> _onLoad(LoadKategori event, Emitter<KategoriState> emit) async {
    emit(KategoriLoading());
    try {
      final list = await _repo.getAll();
      emit(KategoriLoaded(list));
    } catch (e) {
      emit(KategoriError(e.toString()));
    }
  }

  Future<void> _onAdd(AddKategori event, Emitter<KategoriState> emit) async {
    try {
      await _repo.insert(Kategori(
        id: 0,
        nama: event.nama,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ));
      add(LoadKategori());
    } catch (e) {
      emit(KategoriError(e.toString()));
    }
  }

  Future<void> _onDelete(DeleteKategori event, Emitter<KategoriState> emit) async {
    try {
      await _repo.delete(event.id);
      add(LoadKategori());
    } catch (e) {
      emit(KategoriError(e.toString()));
    }
  }
}
