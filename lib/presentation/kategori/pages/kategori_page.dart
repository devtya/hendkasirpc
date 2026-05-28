import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../blocs/kategori/kategori_bloc.dart';
import '../../blocs/kategori/kategori_event.dart';
import '../../blocs/kategori/kategori_state.dart';

class KategoriPage extends StatefulWidget {
  const KategoriPage({super.key});

  @override
  State<KategoriPage> createState() => _KategoriPageState();
}

class _KategoriPageState extends State<KategoriPage> {
  @override
  void initState() {
    super.initState();
    context.read<KategoriBloc>().add(LoadKategori());
  }

  void _showAddDialog() {
    final ctl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Kategori'),
        content: TextField(controller: ctl, decoration: const InputDecoration(labelText: 'Nama kategori'), autofocus: true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(onPressed: () {
            if (ctl.text.trim().isNotEmpty) {
              context.read<KategoriBloc>().add(AddKategori(ctl.text.trim()));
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
        title: const Text('Kategori'),
        actions: [IconButton(icon: const Icon(Icons.add), onPressed: _showAddDialog)],
      ),
      body: BlocBuilder<KategoriBloc, KategoriState>(
        builder: (context, state) {
          if (state is KategoriLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is KategoriLoaded) {
            if (state.list.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.category, size: 64, color: AppColors.textSecondaryLight.withAlpha(100)),
                    const SizedBox(height: 16),
                    Text('Belum ada kategori', style: AppTypography.titleMedium),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(onPressed: _showAddDialog, icon: const Icon(Icons.add), label: const Text('Tambah Kategori')),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.list.length,
              itemBuilder: (_, i) {
                final k = state.list[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.folder, color: AppColors.primary, size: 20),
                    ),
                    title: Text(k.nama, style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      onPressed: () => context.read<KategoriBloc>().add(DeleteKategori(k.id)),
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
