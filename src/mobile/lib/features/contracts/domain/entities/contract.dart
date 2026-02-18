import 'package:equatable/equatable.dart';

class Contract extends Equatable {
  final String id;
  final String contractorName;
  final String artistName;
  final DateTime eventDate;
  final String eventDescription;
  final int durationHours;
  final double proposedValue;
  final String? observations;
  final String status;
  final DateTime createdAt;

  const Contract({
    required this.id,
    required this.contractorName,
    required this.artistName,
    required this.eventDate,
    required this.eventDescription,
    required this.durationHours,
    required this.proposedValue,
    this.observations,
    required this.status,
    required this.createdAt,
  });

  bool get isPending => status.toUpperCase() == 'PENDING';
  bool get isAccepted => status.toUpperCase() == 'ACCEPTED';
  bool get isRejected => status.toUpperCase() == 'REJECTED';

  @override
  List<Object?> get props => [id, status];
}

class ContractListItem extends Equatable {
  final String id;
  final String contractorName;
  final DateTime eventDate;
  final double proposedValue;
  final String status;

  const ContractListItem({
    required this.id,
    required this.contractorName,
    required this.eventDate,
    required this.proposedValue,
    required this.status,
  });

  @override
  List<Object?> get props => [id];
}
