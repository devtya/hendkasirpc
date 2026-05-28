import 'package:equatable/equatable.dart';

abstract class SyncEvent extends Equatable {
  const SyncEvent();

  @override
  List<Object?> get props => [];
}

class SyncNow extends SyncEvent {}

class SyncAutoTrigger extends SyncEvent {}

class SyncResetStatus extends SyncEvent {}
