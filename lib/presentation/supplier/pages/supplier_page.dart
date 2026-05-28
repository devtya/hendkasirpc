import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../blocs/supplier/supplier_bloc.dart';
import '../../blocs/supplier/supplier_event.dart';
import '../../blocs/supplier/supplier_state.dart';

class SupplierPage extends StatefulWidget {
  const SupplierPage({super.key});

  @override
  State<SupplierPage> createState() => _SupplierPageState();
}

class _SupplierPageState extends State<SupplierPage> {
  @override
  void initState() {
    super.initState();
    context.read<SupplierBloc>().add(LoadSupplier());
  }

  void _showAddDialog() {
    final namaCtl = TextEditingController();
    final telpCtl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Tambah Supplier'),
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
              context.read<SupplierBloc>().add(AddSupplier(namaCtl.text.trim(), telepon: telpCtl.text.trim()));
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
        title: const Text('Supplier'),
        actions: [IconButton(icon: const Icon(Icons.add), onPressed: _showAddDialog)],
      ),
      body: BlocBuilder<SupplierBloc, SupplierState>(
        builder: (context, state) {
          if (state is SupplierLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is SupplierLoaded) {
            if (state.list.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.local_shipping, size: 64, color: AppColors.textSecondaryLight.withAlpha(100)),
                    const SizedBox(height: 16),
                    Text('Belum ada supplier', style: AppTypography.titleMedium),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(onPressed: _showAddDialog, icon: const Icon(Icons.add), label: const Text('Tambah Supplier')),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.list.length,
              itemBuilder: (_, i) {
                final s = state.list[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(25),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.business, color: AppColors.primary, size: 20),
                    ),
                    title: Text(s.nama, style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                    subtitle: s.telepon != null ? Text(s.telepon!, style: AppTypography.bodySmall) : null,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: AppColors.error),
                      onPressed: () => context.read<SupplierBloc>().add(DeleteSupplier(s.id)),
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
