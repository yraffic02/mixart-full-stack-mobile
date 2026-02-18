import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/wallet.dart';
import '../../domain/repositories/wallet_repository.dart';

part 'wallet_event.dart';
part 'wallet_state.dart';

class WalletBloc extends Bloc<WalletEvent, WalletState> {
  WalletBloc(this._repository) : super(const WalletInitial()) {
    on<WalletLoadRequested>(_onLoad);
  }

  final WalletRepository _repository;

  Future<void> _onLoad(
    WalletLoadRequested event,
    Emitter<WalletState> emit,
  ) async {
    emit(const WalletLoading());
    try {
      final wallet = await _repository.getWallet();
      final transactions = await _repository.getTransactions();
      emit(WalletLoaded(wallet, transactions));
    } catch (e) {
      emit(WalletError(e.toString()));
    }
  }
}
