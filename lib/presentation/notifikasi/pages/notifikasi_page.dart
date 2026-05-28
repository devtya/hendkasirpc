import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../blocs/notifikasi/notifikasi_bloc.dart';
import '../../blocs/notifikasi/notifikasi_event.dart';
import '../../blocs/notifikasi/notifikasi_state.dart';

class NotifikasiPage extends StatefulWidget {
  const NotifikasiPage({super.key});

  @override
  State<NotifikasiPage> createState() => _NotifikasiPageState();
}

class _NotifikasiPageState extends State<NotifikasiPage> {
  @override
  void initState() {
    super.initState();
    context.read<NotifikasiBloc>().add(LoadNotifikasi());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifikasi')),
      body: BlocBuilder<NotifikasiBloc, NotifikasiState>(
        builder: (context, state) {
          if (state is NotifikasiLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is NotifikasiLoaded) {
            if (state.list.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.notifications_none, size: 64, color: AppColors.textSecondaryLight.withAlpha(100)),
                    const SizedBox(height: 16),
                    Text('Tidak ada notifikasi', style: AppTypography.titleMedium),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.list.length,
              itemBuilder: (_, i) {
                final n = state.list[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: (n.dibaca ? AppColors.textSecondaryLight : AppColors.primary).withAlpha(25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        n.dibaca ? Icons.notifications_off : Icons.notifications_active,
                        color: n.dibaca ? AppColors.textSecondaryLight : AppColors.primary,
                        size: 20,
                      ),
                    ),
                    title: Text(n.judul, style: AppTypography.bodyMedium.copyWith(
                      fontWeight: n.dibaca ? FontWeight.normal : FontWeight.w600,
                    )),
                    subtitle: Text(n.pesan, style: AppTypography.bodySmall),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '${n.createdAt.day}/${n.createdAt.month}/${n.createdAt.year}',
                          style: AppTypography.bodySmall,
                        ),
                        if (!n.dibaca) ...[
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.check, color: Colors.green),
                            onPressed: () => context.read<NotifikasiBloc>().add(MarkReadNotifikasi(n.id)),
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
