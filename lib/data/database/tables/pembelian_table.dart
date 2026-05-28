import 'package:drift/drift.dart';

import 'supplier_table.dart';

class PembelianTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get invoice => text().unique()();
  IntColumn get supplierId => integer().references(SupplierTable, #id)();
  RealColumn get total => real()();
  DateTimeColumn get createdAt => dateTime()();
}
