import 'package:drift/drift.dart';

import 'pending_pembelian_table.dart';
import 'produk_table.dart';
import 'satuan_produk_table.dart';

class PendingPembelianItemTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get pendingId => integer().references(PendingPembelianTable, #id)();
  IntColumn get produkId => integer().references(ProdukTable, #id)();
  IntColumn get qty => integer()();
  RealColumn get hargaSatuan => real()();
  RealColumn get subtotal => real()();
  IntColumn get satuanId => integer().references(SatuanProdukTable, #id).nullable()();
  RealColumn get konversi => real().withDefault(const Constant(1))();
}
