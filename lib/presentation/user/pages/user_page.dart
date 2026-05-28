import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../domain/entities/user.dart';
import '../../blocs/auth/auth_bloc.dart';
import '../../blocs/auth/auth_state.dart';
import '../../blocs/user/user_bloc.dart';
import '../../blocs/user/user_event.dart';
import '../../blocs/user/user_state.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});

  @override
  State<UserPage> createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  @override
  void initState() {
    super.initState();
    context.read<UserBloc>().add(LoadUsers());
  }

  void _showForm({User? existing}) {
    final ctlNama = TextEditingController(text: existing?.nama ?? '');
    final ctlEmail = TextEditingController(text: existing?.email ?? '');
    final ctlUsername = TextEditingController(text: existing?.username ?? '');
    final ctlPassword = TextEditingController();
    String role = existing?.role ?? 'kasir';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(existing != null ? 'Edit User' : 'Tambah User'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: ctlNama, decoration: const InputDecoration(labelText: 'Nama'), autofocus: true),
                const SizedBox(height: 12),
                TextField(controller: ctlEmail, decoration: const InputDecoration(labelText: 'Email')),
                const SizedBox(height: 12),
                TextField(controller: ctlUsername, decoration: const InputDecoration(labelText: 'Username')),
                if (existing == null) ...[
                  const SizedBox(height: 12),
                  TextField(controller: ctlPassword, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
                ],
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: role,
                  decoration: const InputDecoration(labelText: 'Role'),
                  items: const [
                    DropdownMenuItem(value: 'owner', child: Text('Owner')),
                    DropdownMenuItem(value: 'admin', child: Text('Admin')),
                    DropdownMenuItem(value: 'kasir', child: Text('Kasir')),
                  ],
                  onChanged: (v) => setDialogState(() => role = v!),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
            ElevatedButton(onPressed: () {
              if (existing != null) {
                context.read<UserBloc>().add(UpdateUser(existing.copyWith(
                  nama: ctlNama.text.isNotEmpty ? ctlNama.text : null,
                  email: ctlEmail.text.isNotEmpty ? ctlEmail.text : null,
                  username: ctlUsername.text.isNotEmpty ? ctlUsername.text : null,
                  role: role,
                )));
              } else {
                context.read<UserBloc>().add(CreateUser(
                  nama: ctlNama.text.isNotEmpty ? ctlNama.text : null,
                  email: ctlEmail.text.isNotEmpty ? ctlEmail.text : null,
                  username: ctlUsername.text.isNotEmpty ? ctlUsername.text : null,
                  password: ctlPassword.text,
                  role: role,
                ));
              }
              Navigator.pop(ctx);
            }, child: const Text('Simpan')),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(User user) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus User'),
        content: Text('Hapus ${user.nama ?? user.email ?? user.username}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          ElevatedButton(
            onPressed: () {
              context.read<UserBloc>().add(DeleteUser(user.id));
              Navigator.pop(ctx);
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = (context.read<AuthBloc>().state as Authenticated).user;
    final isAdmin = currentUser.isAdmin;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengguna'),
        actions: [
          if (isAdmin)
            IconButton(icon: const Icon(Icons.add), onPressed: () => _showForm()),
        ],
      ),
      body: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          if (state is UserLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is UserLoaded) {
            if (state.list.isEmpty) {
              return Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.people_outline, size: 64, color: AppColors.textSecondaryLight.withAlpha(100)),
                    const SizedBox(height: 16),
                    Text('Belum ada pengguna', style: AppTypography.titleMedium),
                  ],
                ),
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.list.length,
              itemBuilder: (_, i) {
                final u = state.list[i];
                final isSelf = u.id == currentUser.id;
                final roleColor = u.role == 'owner'
                    ? Colors.amber
                    : u.role == 'admin'
                        ? Colors.blue
                        : AppColors.textSecondaryLight;
                final roleIcon = u.role == 'owner'
                    ? Icons.star
                    : u.role == 'admin'
                        ? Icons.shield
                        : Icons.person;

                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: AppColors.primary.withAlpha(25),
                      child: Text(
                        (u.nama ?? u.email ?? '?')[0].toUpperCase(),
                        style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600),
                      ),
                    ),
                    title: Text(
                      u.nama ?? u.email ?? 'User',
                      style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Row(
                      children: [
                        Icon(roleIcon, size: 14, color: roleColor),
                        const SizedBox(width: 4),
                        Text(u.role, style: AppTypography.bodySmall.copyWith(color: roleColor)),
                        if (u.email != null) ...[
                          const SizedBox(width: 8),
                          Text(u.email!, style: AppTypography.bodySmall),
                        ],
                      ],
                    ),
                    trailing: isSelf
                        ? const Chip(label: Text('Saya', style: TextStyle(fontSize: 11)))
                        : (isAdmin
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit_outlined, size: 18),
                                    onPressed: () => _showForm(existing: u),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, color: AppColors.error, size: 18),
                                    onPressed: () => _confirmDelete(u),
                                  ),
                                ],
                              )
                            : const SizedBox.shrink()),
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
