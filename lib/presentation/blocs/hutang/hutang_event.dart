import 'package:equatable/equatable.dart';

abstract class HutangEvent extends Equatable {
  const HutangEvent();

  @override
  List<Object?> get props => [];
}

class LoadHutang extends HutangEvent {}

class UpdateStatusHutang extends HutangEvent {
  final int id;
  final String status;
  const UpdateStatusHutang(this.id, this.status);

  @override
  List<Object?> get props => [id, status];
}
