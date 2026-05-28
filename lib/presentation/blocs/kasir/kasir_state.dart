import 'package:equatable/equatable.dart';

class CartItem extends Equatable {
  final int produkId;
  final String nama;
  final double harga;
  final int qty;

  const CartItem({
    required this.produkId,
    required this.nama,
    required this.harga,
    this.qty = 1,
  });

  double get subtotal => harga * qty;

  CartItem copyWith({int? qty}) => CartItem(produkId: produkId, nama: nama, harga: harga, qty: qty ?? this.qty);

  @override
  List<Object?> get props => [produkId, nama, harga, qty];
}

abstract class KasirState extends Equatable {
  const KasirState();

  @override
  List<Object?> get props => [];
}

class KasirInitial extends KasirState {
  final List<CartItem> items;
  final double jumlahBayar;

  const KasirInitial({this.items = const [], this.jumlahBayar = 0});

  double get total => items.fold(0, (s, i) => s + i.subtotal);

  @override
  List<Object?> get props => [items, jumlahBayar];
}

class KasirLoading extends KasirState {}

class KasirSuccess extends KasirState {
  final String invoiceNumber;
  final double kembalian;

  const KasirSuccess(this.invoiceNumber, this.kembalian);

  @override
  List<Object?> get props => [invoiceNumber, kembalian];
}

class KasirError extends KasirState {
  final String message;
  const KasirError(this.message);

  @override
  List<Object?> get props => [message];
}
