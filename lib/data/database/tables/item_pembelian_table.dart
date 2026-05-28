import 'package:drift/drift.dart';

import 'pembelian_table.dart';
import 'produk_table.dart';
import 'satuan_produk_table.dart';

class ItemPembelianTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get pembelianId => integer().references(PembelianTable, #id)();
  IntColumn get produkId => integer().references(ProdukTable, #id)();
  IntColumn get qty => integer()();
  RealColumn get hargaSatuan => real()();
  RealColumn get subtotal => real()();
  IntColumn get satuanId => integer().references(SatuanProdukTable, #id).nullable()();
  RealColumn get konversi => real().withDefault(const Constant(1))();
}
