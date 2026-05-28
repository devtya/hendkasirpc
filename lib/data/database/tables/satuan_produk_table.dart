import 'package:drift/drift.dart';

import 'produk_table.dart';

class SatuanProdukTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get produkId => integer().references(ProdukTable, #id)();
  TextColumn get nama => text()();
  RealColumn get konversi => real()();
  RealColumn get hargaPokok => real()();
  RealColumn get hargaJual => real()();
}
