import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/supplier.dart';
import '../../../domain/repositories/supplier_repository.dart';
import 'supplier_event.dart';
import 'supplier_state.dart';

class SupplierBloc extends Bloc<SupplierEvent, SupplierState> {
  final SupplierRepository _repo;

  SupplierBloc(this._repo) : super(SupplierInitial()) {
    on<LoadSupplier>(_onLoad);
    on<AddSupplier>(_onAdd);
    on<DeleteSupplier>(_onDelete);
  }

  Future<void> _onLoad(LoadSupplier event, Emitter<SupplierState> emit) async {
    emit(SupplierLoading());
    try {
      final list = await _repo.getAll();
      emit(SupplierLoaded(list));
    } catch (e) {
      emit(SupplierError(e.toString()));
    }
  }

  Future<void> _onAdd(AddSupplier event, Emitter<SupplierState> emit) async {
    try {
      await _repo.insert(Supplier(
        id: 0,
        nama: event.nama,
        telepon: event.telepon,
        alamat: event.alamat,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      ));
      add(LoadSupplier());
    } catch (e) {
      emit(SupplierError(e.toString()));
    }
  }

  Future<void> _onDelete(DeleteSupplier event, Emitter<SupplierState> emit) async {
    try {
      await _repo.delete(event.id);
      add(LoadSupplier());
    } catch (e) {
      emit(SupplierError(e.toString()));
    }
  }
}
