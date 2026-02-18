import 'package:get_it/get_it.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../api/api_client.dart';
import '../../features/artists/data/datasources/artist_remote_datasource.dart';
import '../../features/artists/data/repositories/artist_repository_impl.dart';
import '../../features/artists/domain/repositories/artist_repository.dart';
import '../../features/artists/presentation/bloc/artists_bloc.dart';
import '../../features/auth/data/datasources/auth_local_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/contracts/data/datasources/contract_remote_datasource.dart';
import '../../features/contracts/data/repositories/contract_repository_impl.dart';
import '../../features/contracts/domain/repositories/contract_repository.dart';
import '../../features/contracts/presentation/bloc/contracts_bloc.dart';
import '../../features/wallet/data/datasources/wallet_remote_datasource.dart';
import '../../features/wallet/data/repositories/wallet_repository_impl.dart';
import '../../features/wallet/domain/repositories/wallet_repository.dart';
import '../../features/wallet/presentation/bloc/wallet_bloc.dart';

final sl = GetIt.instance;

Future<void> setupInjection() async {
  // Core
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // Auth
  sl.registerLazySingleton<AuthLocalDatasource>(
    () => AuthLocalDatasourceImpl(FlutterSecureStorage()),
  );
  sl.registerLazySingleton<AuthRemoteDatasource>(
    () => AuthRemoteDatasourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDatasource>(), sl<AuthLocalDatasource>(), sl<ApiClient>()),
  );
  sl.registerFactory<AuthBloc>(() => AuthBloc(sl<AuthRepository>()));

  // Artists
  sl.registerLazySingleton<ArtistRemoteDatasource>(
    () => ArtistRemoteDatasourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<ArtistRepository>(
    () => ArtistRepositoryImpl(sl<ArtistRemoteDatasource>()),
  );
  sl.registerFactory<ArtistsBloc>(() => ArtistsBloc(sl<ArtistRepository>()));

  // Contracts
  sl.registerLazySingleton<ContractRemoteDatasource>(
    () => ContractRemoteDatasourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<ContractRepository>(
    () => ContractRepositoryImpl(sl<ContractRemoteDatasource>()),
  );
  sl.registerFactory<ContractsBloc>(() => ContractsBloc(sl<ContractRepository>()));

  // Wallet
  sl.registerLazySingleton<WalletRemoteDatasource>(
    () => WalletRemoteDatasourceImpl(sl<ApiClient>()),
  );
  sl.registerLazySingleton<WalletRepository>(
    () => WalletRepositoryImpl(sl<WalletRemoteDatasource>()),
  );
  sl.registerFactory<WalletBloc>(() => WalletBloc(sl<WalletRepository>()));
}
