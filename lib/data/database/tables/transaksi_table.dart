import 'package:drift/drift.dart';

import 'pelanggan_table.dart';

class TransaksiTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get invoiceNumber => text().unique()();
  IntColumn get pelangganId => integer().references(PelangganTable, #id).nullable()();
  RealColumn get total => real()();
  RealColumn get bayar => real()();
  RealColumn get kembali => real()();
  TextColumn get status => text()();
  DateTimeColumn get createdAt => dateTime()();
}
