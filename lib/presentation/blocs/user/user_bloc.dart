import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../domain/entities/user.dart';
import '../../../domain/repositories/user_repository.dart';
import 'user_event.dart';
import 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository _repo;

  UserBloc(this._repo) : super(UserInitial()) {
    on<LoadUsers>(_onLoad);
    on<CreateUser>(_onCreate);
    on<UpdateUser>(_onUpdate);
    on<DeleteUser>(_onDelete);
  }

  Future<void> _onLoad(LoadUsers event, Emitter<UserState> emit) async {
    emit(UserLoading());
    try {
      final list = await _repo.getAll();
      emit(UserLoaded(list));
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onCreate(CreateUser event, Emitter<UserState> emit) async {
    try {
      await _repo.create(User(
        id: 0,
        username: event.username,
        password: event.password,
        role: event.role,
        nama: event.nama,
        email: event.email,
        tokoId: event.tokoId,
      ));
      add(LoadUsers());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onUpdate(UpdateUser event, Emitter<UserState> emit) async {
    try {
      await _repo.update(event.user);
      add(LoadUsers());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }

  Future<void> _onDelete(DeleteUser event, Emitter<UserState> emit) async {
    try {
      await _repo.delete(event.id);
      add(LoadUsers());
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}
