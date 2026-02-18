import '../../domain/entities/wallet.dart';

class WalletModel extends Wallet {
  const WalletModel({required super.id, required super.balance});

  factory WalletModel.fromJson(Map<String, dynamic> json) {
    return WalletModel(
      id: json['id'] as String,
      balance: (json['balance'] as num).toDouble(),
    );
  }
}

class WalletTransactionModel extends WalletTransaction {
  const WalletTransactionModel({
    required super.id,
    required super.amount,
    required super.createdAt,
    required super.contractRequestId,
  });

  factory WalletTransactionModel.fromJson(Map<String, dynamic> json) {
    return WalletTransactionModel(
      id: json['id'] as String,
      amount: (json['amount'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      contractRequestId: json['contractRequestId'] as String,
    );
  }
}
