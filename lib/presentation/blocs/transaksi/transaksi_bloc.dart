import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/repositories/transaksi_repository.dart';
import 'transaksi_event.dart';
import 'transaksi_state.dart';

class TransaksiBloc extends Bloc<TransaksiEvent, TransaksiState> {
  final TransaksiRepository _repo;

  TransaksiBloc(this._repo) : super(TransaksiInitial()) {
    on<LoadTransaksi>(_onLoad);
  }

  Future<void> _onLoad(LoadTransaksi event, Emitter<TransaksiState> emit) async {
    emit(TransaksiLoading());
    try {
      final list = await _repo.getAll();
      emit(TransaksiLoaded(list));
    } catch (e) {
      emit(TransaksiError(e.toString()));
    }
  }
}
