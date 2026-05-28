import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_typography.dart';
import '../blocs/auth/auth_bloc.dart';
import '../blocs/auth/auth_event.dart';
import '../blocs/auth/auth_state.dart';
import '../dashboard/pages/dashboard_page.dart';
import '../kasir/pages/kasir_page.dart';
import '../kategori/pages/kategori_page.dart';
import '../pelanggan/pages/pelanggan_page.dart';
import '../hutang/pages/hutang_page.dart';
import '../notifikasi/pages/notifikasi_page.dart';
import '../pembelian/pages/pembelian_page.dart';
import '../pengaturan/pages/settings_page.dart';
import '../produk/pages/produk_page.dart';
import '../supplier/pages/supplier_page.dart';
import '../transaksi/pages/transaksi_page.dart';
import '../user/pages/user_page.dart';

enum MenuItem {
  dashboard('Dashboard', Icons.dashboard),
  kasir('Kasir', Icons.point_of_sale),
  produk('Produk', Icons.inventory_2),
  kategori('Kategori', Icons.category),
  pelanggan('Pelanggan', Icons.people),
  supplier('Supplier', Icons.local_shipping),
  hutang('Hutang', Icons.account_balance),
  pembelian('Pembelian', Icons.shopping_cart),
  transaksi('Transaksi', Icons.receipt_long),
  notifikasi('Notifikasi', Icons.notifications),
  pengguna('Pengguna', Icons.people_outline),
  pengaturan('Pengaturan', Icons.settings);

  final String label;
  final IconData icon;
  const MenuItem(this.label, this.icon);
}

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  MenuItem _selected = MenuItem.dashboard;

  final _pages = const [
    DashboardPage(),
    KasirPage(),
    ProdukPage(),
    KategoriPage(),
    PelangganPage(),
    SupplierPage(),
    HutangPage(),
    PembelianPage(),
    TransaksiPage(),
    NotifikasiPage(),
    UserPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final user = (context.read<AuthBloc>().state as Authenticated).user;

    return Scaffold(
      body: Row(
        children: [
          _Sidebar(
            selected: _selected,
            user: user,
            onSelected: (item) => setState(() => _selected = item),
            onLogout: () => context.read<AuthBloc>().add(LogoutRequested()),
          ),
          Expanded(
            child: IndexedStack(
              index: _selected.index,
              children: _pages,
            ),
          ),
        ],
      ),
    );
  }
}

class _Sidebar extends StatelessWidget {
  final MenuItem selected;
  final dynamic user;
  final ValueChanged<MenuItem> onSelected;
  final VoidCallback onLogout;

  const _Sidebar({
    required this.selected,
    required this.user,
    required this.onSelected,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      decoration: BoxDecoration(
        color: context.read<AuthBloc>().state is Authenticated
            ? AppColors.surfaceLight
            : AppColors.surfaceDark,
        border: const Border(
          right: BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withAlpha(25),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.store, color: AppColors.primary, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Text('Hend Kasir', style: AppTypography.titleLarge),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: AppColors.primary,
                      child: Text(
                        (user.nama ?? user.email ?? 'U')[0].toUpperCase(),
                        style: const TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.w600),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(user.nama ?? user.email ?? 'User',
                              style: AppTypography.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                          Text(user.role, style: AppTypography.bodySmall.copyWith(color: AppColors.textSecondaryLight)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: MenuItem.values.map((item) {
                final active = item == selected;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  child: Material(
                    color: active ? AppColors.primary.withAlpha(25) : Colors.transparent,
                    borderRadius: BorderRadius.circular(10),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: () => onSelected(item),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        child: Row(
                          children: [
                            Icon(
                              item.icon,
                              size: 20,
                              color: active ? AppColors.primary : AppColors.textSecondaryLight,
                            ),
                            const SizedBox(width: 12),
                            Text(
                              item.label,
                              style: AppTypography.bodyMedium.copyWith(
                                color: active ? AppColors.primary : AppColors.textSecondaryLight,
                                fontWeight: active ? FontWeight.w600 : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Material(
              borderRadius: BorderRadius.circular(10),
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: onLogout,
                child: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                  child: Row(
                    children: [
                      Icon(Icons.logout, size: 20, color: AppColors.error),
                      SizedBox(width: 12),
                      Text('Logout', style: TextStyle(color: AppColors.error)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
