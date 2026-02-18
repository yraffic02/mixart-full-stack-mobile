import '../entities/contract.dart';

abstract class ContractRepository {
  Future<Contract> createContract({
    required String artistId,
    required DateTime eventDate,
    required String eventDescription,
    required int durationHours,
    required double proposedValue,
    String? observations,
  });
  Future<List<ContractListItem>> getReceivedContracts();
  Future<Contract?> getContractById(String id);
  Future<void> acceptContract(String id);
  Future<void> rejectContract(String id);
}
