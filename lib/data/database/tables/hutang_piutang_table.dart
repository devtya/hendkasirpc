import 'package:drift/drift.dart';

import 'pelanggan_table.dart';
import 'supplier_table.dart';

class HutangPiutangTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get transaksiId => integer().nullable()();
  IntColumn get supplierId => integer().references(SupplierTable, #id).nullable()();
  IntColumn get pelangganId => integer().references(PelangganTable, #id).nullable()();
  RealColumn get jumlah => real()();
  TextColumn get status => text()();
  DateTimeColumn get jatuhTempo => dateTime().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}
