import 'package:drift/drift.dart';

import 'produk_table.dart';
import 'transaksi_table.dart';

class TransaksiItemTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get transaksiId => integer().references(TransaksiTable, #id)();
  IntColumn get produkId => integer().references(ProdukTable, #id)();
  IntColumn get qty => integer()();
  RealColumn get hargaSatuan => real()();
  RealColumn get subtotal => real()();
}
