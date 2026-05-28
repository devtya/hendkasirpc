import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../blocs/sync/sync_bloc.dart';
import '../../blocs/sync/sync_event.dart';
import '../../blocs/sync/sync_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Pengaturan Aplikasi', style: AppTypography.titleLarge),
          const SizedBox(height: 16),
          _SettingsItem(
            icon: Icons.print,
            title: 'Printer',
            subtitle: 'Konfigurasi printer thermal USB',
            onTap: () {},
          ),
          const Divider(),
          BlocBuilder<SyncBloc, SyncState>(
            builder: (context, state) {
              return _SettingsItem(
                icon: state is SyncInProgress ? Icons.sync : Icons.cloud_sync,
                title: 'Sinkronisasi Cloud',
                subtitle: state is SyncInProgress
                    ? 'Menyinkronkan...'
                    : state is SyncSuccess
                        ? 'Berhasil sync ${state.sent} data'
                        : state is SyncError
                            ? 'Gagal: ${state.message}'
                            : 'Sinkronkan data ke Supabase',
                trailing: state is SyncInProgress
                    ? const SizedBox(
                        width: 20, height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : null,
                onTap: state is SyncInProgress
                    ? null
                    : () => context.read<SyncBloc>().add(SyncNow()),
              );
            },
          ),
          const Divider(),
          _SettingsItem(
            icon: Icons.palette,
            title: 'Tema',
            subtitle: 'Light / Dark / System',
            onTap: () {},
          ),
          const Divider(),
          _SettingsItem(
            icon: Icons.info_outline,
            title: 'Tentang Aplikasi',
            subtitle: 'Hend Kasir PC v1.0.0',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final Widget? trailing;

  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: AppColors.primary.withAlpha(25),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(title, style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
      subtitle: Text(subtitle, style: AppTypography.bodySmall),
      trailing: trailing ?? const Icon(Icons.chevron_right, color: AppColors.textSecondaryLight),
      onTap: onTap,
    );
  }
}
