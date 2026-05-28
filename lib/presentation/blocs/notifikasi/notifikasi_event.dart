import 'package:equatable/equatable.dart';

abstract class NotifikasiEvent extends Equatable {
  const NotifikasiEvent();

  @override
  List<Object?> get props => [];
}

class LoadNotifikasi extends NotifikasiEvent {}

class MarkReadNotifikasi extends NotifikasiEvent {
  final int id;
  const MarkReadNotifikasi(this.id);

  @override
  List<Object?> get props => [id];
}
