import 'package:drift/drift.dart';

class NotifikasiTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get judul => text()();
  TextColumn get pesan => text()();
  BoolColumn get dibaca => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
}
