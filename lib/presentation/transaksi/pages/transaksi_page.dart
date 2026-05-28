import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../blocs/transaksi/transaksi_bloc.dart';
import '../../blocs/transaksi/transaksi_event.dart';
import '../../blocs/transaksi/transaksi_state.dart';

class TransaksiPage extends StatefulWidget {
  const TransaksiPage({super.key});

  @override
  State<TransaksiPage> createState() => _TransaksiPageState();
}

class _TransaksiPageState extends State<TransaksiPage> {
  @override
  void initState() {
    super.initState();
    context.read<TransaksiBloc>().add(LoadTransaksi());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi'),
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: BlocBuilder<TransaksiBloc, TransaksiState>(
        builder: (context, state) {
          if (state is TransaksiLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TransaksiLoaded) {
            if (state.list.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.receipt_long, size: 64, color: AppColors.textSecondaryLight.withAlpha(100)),
                    const SizedBox(height: 16),
                    Text('Belum ada transaksi', style: AppTypography.titleMedium),
                    const SizedBox(height: 8),
                    Text('Transaksi akan muncul di sini', style: AppTypography.bodyMedium),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.list.length,
              itemBuilder: (_, i) {
                final t = state.list[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: (t.status == 'lunas' ? Colors.green : Colors.orange).withAlpha(25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        t.status == 'lunas' ? Icons.check_circle : Icons.pending,
                        color: t.status == 'lunas' ? Colors.green : Colors.orange, size: 20,
                      ),
                    ),
                    title: Text(t.invoiceNumber, style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    subtitle: Text(t.status, style: AppTypography.bodySmall),
                    trailing: Text('Rp ${t.total.toStringAsFixed(0)}',
                        style: AppTypography.bodyMedium.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600)),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
