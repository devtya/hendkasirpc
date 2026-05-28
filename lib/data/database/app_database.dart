import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/constants/constants.dart';
import 'tables/all_tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  UserTable,
  TokoTable,
  KategoriTable,
  ProdukTable,
  SatuanProdukTable,
  SupplierTable,
  SupplierProdukTable,
  PelangganTable,
  TransaksiTable,
  TransaksiItemTable,
  PembelianTable,
  ItemPembelianTable,
  PendingPembelianTable,
  PendingPembelianItemTable,
  HutangPiutangTable,
  NotifikasiTable,
  SyncRecordTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => AppConstants.dbVersion;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      onCreate: (m) async {
        await m.createAll();
      },
      onUpgrade: (m, from, to) async {
        if (from < 6) {
          await m.createAll();
        }
        if (from < 7) {
          await m.createTable(syncRecordTable);
        }
        if (from < 8) {
          await m.createTable(supplierProdukTable);
        }
        if (from < 9) {
          await m.createTable(tokoTable);
        }
        if (from < 10) {
          await m.addColumn(pendingPembelianTable, pendingPembelianTable.isPpnEnabled);
          await m.addColumn(pendingPembelianTable, pendingPembelianTable.ppnPercent);
        }
        if (from < 13) {
          await m.alterTable(TableMigration(userTable));
        }
        if (from < 17) {
          await m.addColumn(itemPembelianTable, itemPembelianTable.satuanId);
          await m.addColumn(itemPembelianTable, itemPembelianTable.konversi);
          await m.addColumn(pendingPembelianItemTable, pendingPembelianItemTable.satuanId);
          await m.addColumn(pendingPembelianItemTable, pendingPembelianItemTable.konversi);
        }
      },
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, AppConstants.dbName));
    return NativeDatabase(file);
  });
}
