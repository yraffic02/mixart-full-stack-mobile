import '../../domain/entities/wallet.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../datasources/wallet_remote_datasource.dart';

class WalletRepositoryImpl implements WalletRepository {
  WalletRepositoryImpl(this._datasource);

  final WalletRemoteDatasource _datasource;

  @override
  Future<Wallet?> getWallet() => _datasource.getWallet();

  @override
  Future<List<WalletTransaction>> getTransactions() =>
      _datasource.getTransactions();
}
