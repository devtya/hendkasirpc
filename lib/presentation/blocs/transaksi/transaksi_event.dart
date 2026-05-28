import 'package:equatable/equatable.dart';

abstract class TransaksiEvent extends Equatable {
  const TransaksiEvent();

  @override
  List<Object?> get props => [];
}

class LoadTransaksi extends TransaksiEvent {}
