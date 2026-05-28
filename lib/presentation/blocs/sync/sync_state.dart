import 'package:equatable/equatable.dart';

abstract class SyncState extends Equatable {
  const SyncState();

  @override
  List<Object?> get props => [];
}

class SyncIdle extends SyncState {}

class SyncInProgress extends SyncState {}

class SyncSuccess extends SyncState {
  final int sent;
  final int received;
  const SyncSuccess({required this.sent, this.received = 0});

  @override
  List<Object?> get props => [sent, received];
}

class SyncError extends SyncState {
  final String message;
  final int sent;
  const SyncError(this.message, {this.sent = 0});

  @override
  List<Object?> get props => [message, sent];
}
