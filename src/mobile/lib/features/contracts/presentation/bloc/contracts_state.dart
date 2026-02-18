part of 'contracts_bloc.dart';

sealed class ContractsState extends Equatable {
  const ContractsState();

  @override
  List<Object?> get props => [];
}

class ContractsInitial extends ContractsState {
  const ContractsInitial();
}

class ContractsLoading extends ContractsState {
  const ContractsLoading();
}

class ContractsReceivedLoaded extends ContractsState {
  const ContractsReceivedLoaded(this.contracts);

  final List<ContractListItem> contracts;

  @override
  List<Object?> get props => [contracts];
}

class ContractDetailLoaded extends ContractsState {
  const ContractDetailLoaded(this.contract);

  final Contract contract;

  @override
  List<Object?> get props => [contract];
}

class ContractCreateSuccess extends ContractsState {
  const ContractCreateSuccess();
}

class ContractActionSuccess extends ContractsState {
  const ContractActionSuccess();
}

class ContractsError extends ContractsState {
  const ContractsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
