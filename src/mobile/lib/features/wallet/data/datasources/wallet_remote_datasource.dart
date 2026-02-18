import '../../../../core/api/api_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/wallet_model.dart';

abstract class WalletRemoteDatasource {
  Future<WalletModel?> getWallet();
  Future<List<WalletTransactionModel>> getTransactions();
}

class WalletRemoteDatasourceImpl implements WalletRemoteDatasource {
  WalletRemoteDatasourceImpl(this._api);

  final ApiClient _api;

  @override
  Future<WalletModel?> getWallet() async {
    final data = await _api.get(ApiConstants.walletPath) as Map<String, dynamic>?;
    return data == null ? null : WalletModel.fromJson(data);
  }

  @override
  Future<List<WalletTransactionModel>> getTransactions() async {
    final data = await _api.get(ApiConstants.walletTransactionsPath) as List<dynamic>;
    return data
        .map((e) => WalletTransactionModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
