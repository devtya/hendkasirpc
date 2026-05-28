import 'package:drift/drift.dart';

import 'supplier_table.dart';

class PendingPembelianTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get supplierId => integer().references(SupplierTable, #id)();
  RealColumn get total => real()();
  TextColumn get diskonTipe => text().nullable()();
  RealColumn get diskonPersen => real().nullable()();
  RealColumn get diskonNominal => real().nullable()();
  BoolColumn get isPpnEnabled => boolean().withDefault(const Constant(false))();
  RealColumn get ppnPercent => real().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();
}
