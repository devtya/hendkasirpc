import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../blocs/kasir/kasir_bloc.dart';
import '../../blocs/kasir/kasir_event.dart';
import '../../blocs/kasir/kasir_state.dart';

class KasirPage extends StatefulWidget {
  const KasirPage({super.key});

  @override
  State<KasirPage> createState() => _KasirPageState();
}

class _KasirPageState extends State<KasirPage> {
  final _barcodeCtl = TextEditingController();
  final _bayarCtl = TextEditingController();

  @override
  void dispose() {
    _barcodeCtl.dispose();
    _bayarCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<KasirBloc, KasirState>(
      listener: (context, state) {
        if (state is KasirSuccess) {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Pembayaran Berhasil'),
              content: Text('Invoice: ${state.invoiceNumber}\nKembalian: Rp ${state.kembalian.toStringAsFixed(0)}'),
              actions: [
                ElevatedButton(onPressed: () {
                  context.read<KasirBloc>().add(ResetKasir());
                  Navigator.pop(ctx);
                }, child: const Text('OK')),
              ],
            ),
          );
        }
        if (state is KasirError) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        if (state is KasirInitial) {
          return _buildKasir(state);
        }
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }

  Widget _buildKasir(KasirInitial state) {
    return Scaffold(
      appBar: AppBar(title: const Text('Kasir')),
      body: Row(
        children: [
          Expanded(flex: 3, child: _buildLeftPanel(state)),
          Container(width: 1, color: const Color(0xFFE2E8F0)),
          Expanded(flex: 2, child: _buildRightPanel(state)),
        ],
      ),
    );
  }

  Widget _buildLeftPanel(KasirInitial state) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFFE2E8F0)),
          ),
          child: TextField(
            controller: _barcodeCtl,
            decoration: const InputDecoration(
              hintText: 'Scan barcode atau cari produk...',
              prefixIcon: Icon(Icons.qr_code_scanner),
              border: InputBorder.none,
              contentPadding: EdgeInsets.all(16),
            ),
            onSubmitted: (v) {
              if (v.trim().isNotEmpty) {
                context.read<KasirBloc>().add(ScanBarcode(v.trim()));
                _barcodeCtl.clear();
              }
            },
          ),
        ),
        Expanded(
          child: state.items.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.shopping_cart_outlined, size: 64, color: AppColors.textSecondaryLight.withAlpha(80)),
                      const SizedBox(height: 16),
                      Text('Keranjang kosong', style: AppTypography.titleMedium),
                      Text('Scan barcode untuk memulai', style: AppTypography.bodySmall),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: state.items.length,
                  itemBuilder: (_, i) {
                    final item = state.items[i];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        title: Text(item.nama, style: AppTypography.bodyMedium),
                        subtitle: Text('Rp ${item.harga} x ${item.qty}', style: AppTypography.bodySmall),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Rp ${item.subtotal}', style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600, color: AppColors.primary)),
                            const SizedBox(width: 8),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, size: 18),
                              onPressed: () => context.read<KasirBloc>().add(RemoveItem(i)),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildRightPanel(KasirInitial state) {
    return Column(
      children: [
        const Spacer(),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text('Total', style: AppTypography.bodySmall),
              const SizedBox(height: 8),
              Text('Rp ${state.total.toStringAsFixed(0)}', style: AppTypography.headlineLarge.copyWith(color: AppColors.primary)),
              const SizedBox(height: 16),
              TextField(
                controller: _bayarCtl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Jumlah Bayar',
                  prefixText: 'Rp ',
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: state.items.isEmpty
                      ? null
                      : () {
                          final bayar = double.tryParse(_bayarCtl.text) ?? 0;
                          if (bayar <= 0) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Masukkan jumlah bayar')),
                            );
                            return;
                          }
                          context.read<KasirBloc>().add(Bayar(bayar));
                        },
                  child: const Text('Bayar'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
