part of 'contracts_bloc.dart';

sealed class ContractsEvent extends Equatable {
  const ContractsEvent();

  @override
  List<Object?> get props => [];
}

class ContractsLoadReceived extends ContractsEvent {
  const ContractsLoadReceived();
}

class ContractLoadById extends ContractsEvent {
  const ContractLoadById(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

class ContractCreate extends ContractsEvent {
  const ContractCreate({
    required this.artistId,
    required this.eventDate,
    required this.eventDescription,
    required this.durationHours,
    required this.proposedValue,
    this.observations,
  });

  final String artistId;
  final DateTime eventDate;
  final String eventDescription;
  final int durationHours;
  final double proposedValue;
  final String? observations;

  @override
  List<Object?> get props => [artistId, eventDate];
}

class ContractAccept extends ContractsEvent {
  const ContractAccept(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}

class ContractReject extends ContractsEvent {
  const ContractReject(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}
