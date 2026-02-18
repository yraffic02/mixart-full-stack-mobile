import 'package:equatable/equatable.dart';

class Wallet extends Equatable {
  final String id;
  final double balance;

  const Wallet({required this.id, required this.balance});

  @override
  List<Object?> get props => [id, balance];
}

class WalletTransaction extends Equatable {
  final String id;
  final double amount;
  final DateTime createdAt;
  final String contractRequestId;

  const WalletTransaction({
    required this.id,
    required this.amount,
    required this.createdAt,
    required this.contractRequestId,
  });

  @override
  List<Object?> get props => [id];
}
