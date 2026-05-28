import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../blocs/pembelian/pembelian_bloc.dart';
import '../../blocs/pembelian/pembelian_event.dart';
import '../../blocs/pembelian/pembelian_state.dart';

class PembelianPage extends StatefulWidget {
  const PembelianPage({super.key});

  @override
  State<PembelianPage> createState() => _PembelianPageState();
}

class _PembelianPageState extends State<PembelianPage> {
  @override
  void initState() {
    super.initState();
    context.read<PembelianBloc>().add(LoadPembelian());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pembelian'),
        actions: [
          IconButton(icon: const Icon(Icons.add), onPressed: () {}),
        ],
      ),
      body: BlocBuilder<PembelianBloc, PembelianState>(
        builder: (context, state) {
          if (state is PembelianLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is PembelianLoaded) {
            final list = state.list;
            final pending = state.pendingList;
            if (list.isEmpty && pending.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.shopping_cart, size: 64, color: AppColors.textSecondaryLight.withAlpha(100)),
                    const SizedBox(height: 16),
                    Text('Belum ada pembelian', style: AppTypography.titleMedium),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.add),
                      label: const Text('Pembelian Baru'),
                    ),
                  ],
                ),
              );
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (pending.isNotEmpty) ...[
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text('Menunggu Konfirmasi', style: AppTypography.titleMedium),
                  ),
                  ...pending.map((p) => Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.orange.withAlpha(25),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.pending, color: Colors.orange, size: 20),
                      ),
                      title: Text('Supplier #${p.supplierId}', style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      subtitle: Text('Rp ${p.total.toStringAsFixed(0)}', style: AppTypography.bodySmall),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.check_circle, color: Colors.green),
                            onPressed: () => context.read<PembelianBloc>().add(SimpanPembelian(p.id)),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: AppColors.error),
                            onPressed: () => context.read<PembelianBloc>().add(HapusPembelianPending(p.id)),
                          ),
                        ],
                      ),
                    ),
                  )),
                  const Divider(height: 32),
                ],
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text('Riwayat Pembelian', style: AppTypography.titleMedium),
                ),
                ...list.map((p) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.receipt, color: AppColors.primary, size: 20),
                    ),
                    title: Text(p.invoice, style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    subtitle: Text('Rp ${p.total.toStringAsFixed(0)}', style: AppTypography.bodySmall),
                    trailing: Text(
                      '${p.createdAt.day}/${p.createdAt.month}/${p.createdAt.year}',
                      style: AppTypography.bodySmall,
                    ),
                  ),
                )),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
