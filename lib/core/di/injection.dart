import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/services/supabase_sync_service.dart';
import '../../data/database/app_database.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/repositories/hutang_repository_impl.dart';
import '../../data/repositories/kategori_repository_impl.dart';
import '../../data/repositories/notifikasi_repository_impl.dart';
import '../../data/repositories/pelanggan_repository_impl.dart';
import '../../data/repositories/pembelian_repository_impl.dart';
import '../../data/repositories/pending_pembelian_repository_impl.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/repositories/supplier_repository_impl.dart';
import '../../data/repositories/transaksi_repository_impl.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/repositories/hutang_repository.dart';
import '../../domain/repositories/kategori_repository.dart';
import '../../domain/repositories/notifikasi_repository.dart';
import '../../domain/repositories/pelanggan_repository.dart';
import '../../domain/repositories/pembelian_repository.dart';
import '../../domain/repositories/pending_pembelian_repository.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/supplier_repository.dart';
import '../../domain/repositories/transaksi_repository.dart';
import '../../domain/repositories/user_repository.dart';
import '../../presentation/blocs/auth/auth_bloc.dart';
import '../../presentation/blocs/dashboard/dashboard_bloc.dart';
import '../../presentation/blocs/hutang/hutang_bloc.dart';
import '../../presentation/blocs/kasir/kasir_bloc.dart';
import '../../presentation/blocs/kategori/kategori_bloc.dart';
import '../../presentation/blocs/notifikasi/notifikasi_bloc.dart';
import '../../presentation/blocs/pelanggan/pelanggan_bloc.dart';
import '../../presentation/blocs/pembelian/pembelian_bloc.dart';
import '../../presentation/blocs/product/product_bloc.dart';
import '../../presentation/blocs/supplier/supplier_bloc.dart';
import '../../presentation/blocs/sync/sync_bloc.dart';
import '../../presentation/blocs/transaksi/transaksi_bloc.dart';
import '../../presentation/blocs/user/user_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<AppDatabase>(() => AppDatabase());

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton<ProductRepository>(() => ProductRepositoryImpl(sl()));
  sl.registerLazySingleton<KategoriRepository>(() => KategoriRepositoryImpl(sl()));
  sl.registerLazySingleton<PelangganRepository>(() => PelangganRepositoryImpl(sl()));
  sl.registerLazySingleton<SupplierRepository>(() => SupplierRepositoryImpl(sl()));
  sl.registerLazySingleton<TransaksiRepository>(() => TransaksiRepositoryImpl(sl()));
  sl.registerLazySingleton<UserRepository>(() => UserRepositoryImpl(sl()));
  sl.registerLazySingleton<HutangRepository>(() => HutangRepositoryImpl(sl()));
  sl.registerLazySingleton<NotifikasiRepository>(() => NotifikasiRepositoryImpl(sl()));
  sl.registerLazySingleton<PendingPembelianRepository>(() => PendingPembelianRepositoryImpl(sl()));
  sl.registerLazySingleton<PembelianRepository>(() => PembelianRepositoryImpl(sl()));

  sl.registerLazySingleton<SupabaseSyncService>(() => SupabaseSyncService(sl(), Supabase.instance.client));

  sl.registerFactory(() => AuthBloc(sl()));
  sl.registerFactory(() => KategoriBloc(sl()));
  sl.registerFactory(() => PelangganBloc(sl()));
  sl.registerFactory(() => SupplierBloc(sl()));
  sl.registerFactory(() => TransaksiBloc(sl()));
  sl.registerFactory(() => ProductBloc(sl()));
  sl.registerFactory(() => UserBloc(sl()));
  sl.registerFactory(() => HutangBloc(sl()));
  sl.registerFactory(() => NotifikasiBloc(sl()));
  sl.registerFactory(() => PembelianBloc(sl(), sl()));
  sl.registerFactory(() => SyncBloc(sl()));
  sl.registerFactory(() => DashboardBloc(sl(), sl()));
  sl.registerFactory(() => KasirBloc(sl(), sl()));
}
