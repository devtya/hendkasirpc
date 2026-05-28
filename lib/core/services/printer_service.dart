import 'dart:convert';
import 'dart:ffi';

import 'package:ffi/ffi.dart';
import 'package:win32/win32.dart';

class PrinterService {
  PrinterService._();

  static final PrinterService _instance = PrinterService._();
  factory PrinterService() => _instance;

  String _selectedPrinter = '';
  String get selectedPrinter => _selectedPrinter;

  List<String> listPrinters() {
    final printers = <String>[];
    final needed = calloc<Uint32>();
    final count = calloc<Uint32>();

    EnumPrinters(PRINTER_ENUM_LOCAL, null, 2, nullptr, 0, needed, count);

    final buffer = calloc<Uint8>(needed.value);
    final result = EnumPrinters(
      PRINTER_ENUM_LOCAL,
      null,
      2,
      buffer,
      needed.value,
      needed,
      count,
    );

    if (result.value) {
      final printerInfo = buffer.cast<PRINTER_INFO_2>();
      final printerCount = count.value;
      for (var i = 0; i < printerCount; i++) {
        final info = (printerInfo + i).ref;
        final name = info.pPrinterName.toDartString();
        if (name.isNotEmpty) {
          printers.add(name);
        }
      }
    }

    free(buffer);
    free(needed);
    free(count);

    return printers;
  }

  bool selectPrinter(String printerName) {
    _selectedPrinter = printerName;
    return true;
  }

  bool testConnection() {
    if (_selectedPrinter.isEmpty) return false;
    final hPrinter = calloc<Pointer>();
    final result = OpenPrinter(PCWSTR(_selectedPrinter.toNativeUtf16()), hPrinter, null);
    if (result.value) {
      ClosePrinter(PRINTER_HANDLE(hPrinter.value));
    }
    free(hPrinter);
    return result.value;
  }

  bool printRaw(List<int> bytes) {
    if (_selectedPrinter.isEmpty) return false;

    final hPrinter = calloc<Pointer>();
    final openResult = OpenPrinter(
      PCWSTR(_selectedPrinter.toNativeUtf16()),
      hPrinter,
      null,
    );
    if (!openResult.value) {
      free(hPrinter);
      return false;
    }

    final docInfo = calloc<DOC_INFO_1>();
    final docName = 'Hend Kasir Receipt'.toNativeUtf16();
    final dataType = 'RAW'.toNativeUtf16();
    docInfo.ref.pDocName = PWSTR(docName);
    docInfo.ref.pDatatype = PWSTR(dataType);
    docInfo.ref.pOutputFile = PWSTR(nullptr);

    bool success = false;
    final printerHandle = PRINTER_HANDLE(hPrinter.value);
    final docId = StartDocPrinter(printerHandle, 1, docInfo);
    if (docId != 0) {
      if (StartPagePrinter(printerHandle)) {
        final dataPtr = calloc<Uint8>(bytes.length);
        for (var i = 0; i < bytes.length; i++) {
          dataPtr[i] = bytes[i];
        }
        final written = calloc<Uint32>();
        success = WritePrinter(printerHandle, dataPtr, bytes.length, written);

        EndPagePrinter(printerHandle);
        free(dataPtr);
        free(written);
      }
      EndDocPrinter(printerHandle);
    }

    ClosePrinter(printerHandle);
    free(docInfo);
    free(docName);
    free(dataType);
    free(hPrinter);

    return success;
  }

  bool printReceipt({
    required String storeName,
    required String invoiceNumber,
    required DateTime date,
    required List<ReceiptItem> items,
    required double total,
    required double bayar,
    required double kembali,
    String? kasirName,
  }) {
    final buf = StringBuffer();
    buf.writeln('');
    buf.writeln(storeName);
    buf.writeln('=' * 32);
    buf.writeln('No: $invoiceNumber');
    buf.writeln('Tgl: ${_formatDate(date)}');
    if (kasirName != null) buf.writeln('Kasir: $kasirName');
    buf.writeln('=' * 32);

    for (final item in items) {
      buf.writeln(item.nama);
      buf.writeln('  ${item.qty} x ${_formatRupiah(item.harga)}  ${_formatRupiah(item.subtotal)}');
    }

    buf.writeln('=' * 32);
    buf.writeln('Total:${_formatRupiah(total).padLeft(24)}');
    buf.writeln('Bayar:${_formatRupiah(bayar).padLeft(23)}');
    buf.writeln('Kembali:${_formatRupiah(kembali).padLeft(21)}');
    buf.writeln('=' * 32);
    buf.writeln('');
    buf.writeln('Terima kasih');
    buf.writeln('');
    buf.writeln('');
    buf.writeln('');

    final text = buf.toString();
    final bytes = <int>[...utf8.encode(text), 0x1B, 0x6D];

    return printRaw(bytes);
  }

  String _formatDate(DateTime dt) {
    return '${dt.day}/${dt.month}/${dt.year} ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

  String _formatRupiah(double amount) {
    return 'Rp ${amount.toStringAsFixed(0)}';
  }
}

class ReceiptItem {
  final String nama;
  final int qty;
  final double harga;
  final double subtotal;

  const ReceiptItem({
    required this.nama,
    required this.qty,
    required this.harga,
    required this.subtotal,
  });
}
