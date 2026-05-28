import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../domain/entities/hutang_piutang.dart';
import '../../blocs/hutang/hutang_bloc.dart';
import '../../blocs/hutang/hutang_event.dart';
import '../../blocs/hutang/hutang_state.dart';

class HutangPage extends StatefulWidget {
  const HutangPage({super.key});

  @override
  State<HutangPage> createState() => _HutangPageState();
}

class _HutangPageState extends State<HutangPage> {
  @override
  void initState() {
    super.initState();
    context.read<HutangBloc>().add(LoadHutang());
  }

  void _confirmStatus(HutangPiutang item, String newStatus) {
    showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(newStatus == 'lunas' ? 'Lunasi Hutang' : 'Batalkan'),
        content: Text(newStatus == 'lunas'
            ? 'Tandai hutang Rp ${item.jumlah.toStringAsFixed(0)} sebagai lunas?'
            : 'Kembalikan status ke hutang?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          ElevatedButton(onPressed: () {
            Navigator.pop(ctx, true);
            context.read<HutangBloc>().add(UpdateStatusHutang(item.id, newStatus));
          }, child: const Text('Ya')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Hutang Piutang')),
      body: BlocBuilder<HutangBloc, HutangState>(
        builder: (context, state) {
          if (state is HutangLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is HutangLoaded) {
            if (state.list.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.account_balance, size: 64, color: AppColors.textSecondaryLight.withAlpha(100)),
                    const SizedBox(height: 16),
                    Text('Tidak ada hutang/piutang', style: AppTypography.titleMedium),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.list.length,
              itemBuilder: (_, i) {
                final item = state.list[i];
                final isHutang = item.status == 'hutang';
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: (isHutang ? AppColors.error : Colors.green).withAlpha(25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        isHutang ? Icons.arrow_upward : Icons.check_circle,
                        color: isHutang ? AppColors.error : Colors.green,
                        size: 20,
                      ),
                    ),
                    title: Text(
                      isHutang ? 'Hutang' : 'Lunas',
                      style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('Rp ${item.jumlah.toStringAsFixed(0)}', style: AppTypography.bodySmall),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${item.createdAt.day}/${item.createdAt.month}/${item.createdAt.year}',
                          style: AppTypography.bodySmall,
                        ),
                        if (isHutang) ...[
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.check_circle_outline, color: Colors.green),
                            onPressed: () => _confirmStatus(item, 'lunas'),
                          ),
                        ],
                      ],
                    ),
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
