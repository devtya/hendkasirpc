import '../../domain/entities/produk.dart';

class ProductModel {
  const ProductModel._();

  static Produk fromDb({
    required int id,
    required String kode,
    required String nama,
    required double hargaJual,
    double hargaBeli = 0,
    required int stok,
    int? stokMinimum,
    int? kategoriId,
    String? deskripsi,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) {
    return Produk(
      id: id,
      kode: kode,
      nama: nama,
      hargaJual: hargaJual,
      hargaBeli: hargaBeli,
      stok: stok,
      stokMinimum: stokMinimum,
      kategoriId: kategoriId,
      deskripsi: deskripsi,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}
