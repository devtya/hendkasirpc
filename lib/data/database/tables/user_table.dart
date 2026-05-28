import 'package:drift/drift.dart';

class UserTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get username => text().nullable()();
  TextColumn get password => text()();
  TextColumn get role => text()();
  TextColumn get nama => text().nullable()();
  TextColumn get email => text().nullable()();
  IntColumn get tokoId => integer()();
}
