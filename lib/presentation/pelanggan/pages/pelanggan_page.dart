import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../blocs/pelanggan/pelanggan_bloc.dart';
import '../../blocs/pelanggan/pelanggan_event.dart';
import '../../blocs/pelanggan/pelanggan_state.dart';

class PelangganPage extends StatefulWidget {
  const PelangganPage({super.key});

  @override
  State<PelangganPage> createState() => _PelangganPageState();
}

class _PelangganPageState extends State<PelangganPage> {
  @override
  void initState() {
    super.initState();
    context.read<PelangganBloc>().add(LoadPelanggan());
  }

  void _showAddDialog() {
    final namaCtl = TextEditingController();
    final telpCtl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Pelanggan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: namaCtl, decoration: const InputDecoration(labelText: 'Nama'), autofocus: true),
            const SizedBox(height: 12),
            TextField(controller: telpCtl, decoration: const InputDecoration(labelText: 'Telepon')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(onPressed: () {
            if (namaCtl.text.trim().isNotEmpty) {
              context.read<PelangganBloc>().add(AddPelanggan(namaCtl.text.trim(), telepon: telpCtl.text.trim()));
              Navigator.pop(ctx);
            }
          }, child: const Text('Simpan')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pelanggan'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
          IconButton(icon: const Icon(Icons.add), onPressed: _showAddDialog),
        ],
      ),
      body: BlocBuilder<PelangganBloc, PelangganState>(
        builder: (context, state) {
          if (state is PelangganLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is PelangganLoaded) {
            if (state.list.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.people, size: 64, color: AppColors.textSecondaryLight.withAlpha(100)),
                    const SizedBox(height: 16),
                    Text('Belum ada pelanggan', style: AppTypography.titleMedium),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(onPressed: _showAddDialog, icon: const Icon(Icons.add), label: const Text('Tambah Pelanggan')),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.list.length,
              itemBuilder: (_, i) {
                final p = state.list[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(backgroundColor: AppColors.primary.withAlpha(25),
                        child: Text(p.nama[0].toUpperCase(), style: const TextStyle(color: AppColors.primary))),
                    title: Text(p.nama, style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    subtitle: p.telepon != null ? Text(p.telepon!, style: AppTypography.bodySmall) : null,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      onPressed: () => context.read<PelangganBloc>().add(DeletePelanggan(p.id)),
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
