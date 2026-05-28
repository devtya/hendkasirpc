import 'package:drift/drift.dart';

class SyncRecordTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get namaTable => text()();
  IntColumn get localId => integer()();
  TextColumn get uuid => text()();
  IntColumn get tokoId => integer()();
  DateTimeColumn get lastSyncedAt => dateTime()();
}
