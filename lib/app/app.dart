import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../core/di/injection.dart';
import '../core/theme/app_theme.dart';
import '../presentation/auth/pages/login_page.dart';
import '../presentation/auth/pages/register_page.dart';
import '../presentation/blocs/auth/auth_bloc.dart';
import '../presentation/blocs/auth/auth_event.dart';
import '../presentation/blocs/auth/auth_state.dart';
import '../presentation/blocs/dashboard/dashboard_bloc.dart';
import '../presentation/blocs/hutang/hutang_bloc.dart';
import '../presentation/blocs/kasir/kasir_bloc.dart';
import '../presentation/blocs/kategori/kategori_bloc.dart';
import '../presentation/blocs/notifikasi/notifikasi_bloc.dart';
import '../presentation/blocs/pelanggan/pelanggan_bloc.dart';
import '../presentation/blocs/pembelian/pembelian_bloc.dart';
import '../presentation/blocs/product/product_bloc.dart';
import '../presentation/blocs/supplier/supplier_bloc.dart';
import '../presentation/blocs/sync/sync_bloc.dart';
import '../presentation/blocs/transaksi/transaksi_bloc.dart';
import '../presentation/blocs/user/user_bloc.dart';
import '../presentation/home/pages/home_page.dart';

class HendKasirApp extends StatelessWidget {
  const HendKasirApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthBloc>()..add(CheckAuthStatus())),
        BlocProvider(create: (_) => KategoriBloc(sl())),
        BlocProvider(create: (_) => PelangganBloc(sl())),
        BlocProvider(create: (_) => SupplierBloc(sl())),
        BlocProvider(create: (_) => TransaksiBloc(sl())),
        BlocProvider(create: (_) => ProductBloc(sl())),
        BlocProvider(create: (_) => UserBloc(sl())),
        BlocProvider(create: (_) => HutangBloc(sl())),
        BlocProvider(create: (_) => NotifikasiBloc(sl())),
        BlocProvider(create: (_) => PembelianBloc(sl(), sl())),
        BlocProvider(create: (_) => SyncBloc(sl())..startAutoSync()),
        BlocProvider(create: (_) => DashboardBloc(sl(), sl())),
        BlocProvider(create: (_) => KasirBloc(sl(), sl())),
      ],
      child: MaterialApp(
        title: 'Hend Kasir',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        debugShowCheckedModeBanner: false,
        home: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is Authenticated) {
              return const HomePage();
            }
            if (state is Unauthenticated) {
              return const LoginPage();
            }
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          },
        ),
        routes: {
          '/login': (_) => const LoginPage(),
          '/register': (_) => const RegisterPage(),
        },
      ),
    );
  }
}
