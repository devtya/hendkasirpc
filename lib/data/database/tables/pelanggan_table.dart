import 'package:drift/drift.dart';

class PelangganTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get nama => text()();
  TextColumn get telepon => text().nullable()();
  TextColumn get alamat => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
