import 'package:equatable/equatable.dart';

import '../../../domain/entities/kategori.dart';

abstract class KategoriState extends Equatable {
  const KategoriState();

  @override
  List<Object?> get props => [];
}

class KategoriInitial extends KategoriState {}

class KategoriLoading extends KategoriState {}

class KategoriLoaded extends KategoriState {
  final List<Kategori> list;
  const KategoriLoaded(this.list);

  @override
  List<Object?> get props => [list];
}

class KategoriError extends KategoriState {
  final String message;
  const KategoriError(this.message);

  @override
  List<Object?> get props => [message];
}
