import '../../domain/entities/contract.dart';

class ContractModel extends Contract {
  const ContractModel({
    required super.id,
    required super.contractorName,
    required super.artistName,
    required super.eventDate,
    required super.eventDescription,
    required super.durationHours,
    required super.proposedValue,
    super.observations,
    required super.status,
    required super.createdAt,
  });

  factory ContractModel.fromJson(Map<String, dynamic> json) {
    return ContractModel(
      id: json['id'] as String,
      contractorName: json['contractorName'] as String,
      artistName: json['artistName'] as String,
      eventDate: DateTime.parse(json['eventDate'] as String),
      eventDescription: json['eventDescription'] as String,
      durationHours: (json['durationHours'] as num).toInt(),
      proposedValue: (json['proposedValue'] as num).toDouble(),
      observations: json['observations'] as String?,
      status: json['status'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}

class ContractListItemModel extends ContractListItem {
  const ContractListItemModel({
    required super.id,
    required super.contractorName,
    required super.eventDate,
    required super.proposedValue,
    required super.status,
  });

  factory ContractListItemModel.fromJson(Map<String, dynamic> json) {
    return ContractListItemModel(
      id: json['id'] as String,
      contractorName: json['contractorName'] as String,
      eventDate: DateTime.parse(json['eventDate'] as String),
      proposedValue: (json['proposedValue'] as num).toDouble(),
      status: json['status'] as String,
    );
  }
}
