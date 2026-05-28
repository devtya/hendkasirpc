import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/services/supabase_sync_service.dart';
import 'sync_event.dart';
import 'sync_state.dart';

class SyncBloc extends Bloc<SyncEvent, SyncState> {
  final SupabaseSyncService _syncService;
  Timer? _autoTimer;

  SyncBloc(this._syncService) : super(SyncIdle()) {
    on<SyncNow>(_onSyncNow);
    on<SyncAutoTrigger>(_onAutoSync);
    on<SyncResetStatus>(_onReset);
  }

  Future<void> _onSyncNow(SyncNow event, Emitter<SyncState> emit) async {
    emit(SyncInProgress());
    try {
      final result = await _syncService.syncAll();
      if (result.hasError) {
        emit(SyncError('Sync selesai dengan ${result.failed} error', sent: result.sent));
      } else {
        emit(SyncSuccess(sent: result.sent));
      }
    } catch (e) {
      emit(SyncError(e.toString()));
    }
  }

  Future<void> _onAutoSync(SyncAutoTrigger event, Emitter<SyncState> emit) async {
    try {
      await _syncService.syncAll();
    } catch (_) {}
    if (state is SyncInProgress) {
      emit(SyncIdle());
    }
  }

  void _onReset(SyncResetStatus event, Emitter<SyncState> emit) {
    emit(SyncIdle());
  }

  void startAutoSync({Duration interval = const Duration(minutes: 5)}) {
    _autoTimer?.cancel();
    _autoTimer = Timer.periodic(interval, (_) => add(SyncAutoTrigger()));
  }

  void stopAutoSync() {
    _autoTimer?.cancel();
    _autoTimer = null;
  }

  @override
  Future<void> close() {
    stopAutoSync();
    return super.close();
  }
}
