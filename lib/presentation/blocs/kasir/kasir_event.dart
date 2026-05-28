import 'package:equatable/equatable.dart';

abstract class KasirEvent extends Equatable {
  const KasirEvent();

  @override
  List<Object?> get props => [];
}

class ScanBarcode extends KasirEvent {
  final String barcode;
  const ScanBarcode(this.barcode);

  @override
  List<Object?> get props => [barcode];
}

class RemoveItem extends KasirEvent {
  final int index;
  const RemoveItem(this.index);

  @override
  List<Object?> get props => [index];
}

class Bayar extends KasirEvent {
  final double jumlahBayar;
  const Bayar(this.jumlahBayar);

  @override
  List<Object?> get props => [jumlahBayar];
}

class ResetKasir extends KasirEvent {}
