import 'package:equatable/equatable.dart';

import '../../../domain/entities/hutang_piutang.dart';

abstract class HutangState extends Equatable {
  const HutangState();

  @override
  List<Object?> get props => [];
}

class HutangInitial extends HutangState {}

class HutangLoading extends HutangState {}

class HutangLoaded extends HutangState {
  final List<HutangPiutang> list;
  const HutangLoaded(this.list);

  @override
  List<Object?> get props => [list];
}

class HutangError extends HutangState {
  final String message;
  const HutangError(this.message);

  @override
  List<Object?> get props => [message];
}
