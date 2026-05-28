import 'package:drift/drift.dart';

import 'kategori_table.dart';

class ProdukTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get kode => text().unique()();
  TextColumn get nama => text()();
  RealColumn get hargaJual => real()();
  RealColumn get hargaBeli => real()();
  IntColumn get stok => integer()();
  IntColumn get stokMinimum => integer().nullable()();
  IntColumn get kategoriId => integer().references(KategoriTable, #id).nullable()();
  TextColumn get deskripsi => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
