import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repositories/hutang_repository.dart';
import 'hutang_event.dart';
import 'hutang_state.dart';

class HutangBloc extends Bloc<HutangEvent, HutangState> {
  final HutangRepository _repo;

  HutangBloc(this._repo) : super(HutangInitial()) {
    on<LoadHutang>(_onLoad);
    on<UpdateStatusHutang>(_onUpdateStatus);
  }

  Future<void> _onLoad(LoadHutang event, Emitter<HutangState> emit) async {
    emit(HutangLoading());
    try {
      final list = await _repo.getAll();
      emit(HutangLoaded(list));
    } catch (e) {
      emit(HutangError(e.toString()));
    }
  }

  Future<void> _onUpdateStatus(UpdateStatusHutang event, Emitter<HutangState> emit) async {
    try {
      await _repo.updateStatus(event.id, event.status);
      add(LoadHutang());
    } catch (e) {
      emit(HutangError(e.toString()));
    }
  }
}
