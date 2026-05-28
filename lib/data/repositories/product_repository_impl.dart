import 'package:drift/drift.dart' as drift;

import '../database/app_database.dart';
import '../../domain/entities/produk.dart';
import '../../domain/repositories/product_repository.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final AppDatabase _db;

  ProductRepositoryImpl(this._db);

  @override
  Future<List<Produk>> getProducts() async {
    final rows = await _db.select(_db.produkTable).get();
    return rows.map((r) => ProductModel.fromDb(
          id: r.id,
          kode: r.kode,
          nama: r.nama,
          hargaJual: r.hargaJual,
          hargaBeli: r.hargaBeli,
          stok: r.stok,
          stokMinimum: r.stokMinimum,
          kategoriId: r.kategoriId,
          deskripsi: r.deskripsi,
          createdAt: r.createdAt,
          updatedAt: r.updatedAt,
        )).toList();
  }

  @override
  Future<void> addProduct(Produk product) async {
    await _db.into(_db.produkTable).insert(ProdukTableCompanion(
          kode: drift.Value(product.kode),
          nama: drift.Value(product.nama),
          hargaJual: drift.Value(product.hargaJual),
          hargaBeli: drift.Value(product.hargaBeli),
          stok: drift.Value(product.stok),
          stokMinimum: drift.Value(product.stokMinimum),
          kategoriId: drift.Value(product.kategoriId),
          deskripsi: drift.Value(product.deskripsi),
          createdAt: drift.Value(product.createdAt),
          updatedAt: drift.Value(product.updatedAt),
        ));
  }
}
