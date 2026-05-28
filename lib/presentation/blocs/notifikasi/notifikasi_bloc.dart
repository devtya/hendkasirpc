import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repositories/notifikasi_repository.dart';
import 'notifikasi_event.dart';
import 'notifikasi_state.dart';

class NotifikasiBloc extends Bloc<NotifikasiEvent, NotifikasiState> {
  final NotifikasiRepository _repo;

  NotifikasiBloc(this._repo) : super(NotifikasiInitial()) {
    on<LoadNotifikasi>(_onLoad);
    on<MarkReadNotifikasi>(_onMarkRead);
  }

  Future<void> _onLoad(LoadNotifikasi event, Emitter<NotifikasiState> emit) async {
    emit(NotifikasiLoading());
    try {
      final list = await _repo.getAll();
      emit(NotifikasiLoaded(list));
    } catch (e) {
      emit(NotifikasiError(e.toString()));
    }
  }

  Future<void> _onMarkRead(MarkReadNotifikasi event, Emitter<NotifikasiState> emit) async {
    try {
      await _repo.markRead(event.id);
      add(LoadNotifikasi());
    } catch (e) {
      emit(NotifikasiError(e.toString()));
    }
  }
}
