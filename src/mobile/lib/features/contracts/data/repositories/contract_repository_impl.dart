import '../../domain/entities/contract.dart';
import '../../domain/repositories/contract_repository.dart';
import '../datasources/contract_remote_datasource.dart';

class ContractRepositoryImpl implements ContractRepository {
  ContractRepositoryImpl(this._datasource);

  final ContractRemoteDatasource _datasource;

  @override
  Future<Contract> createContract({
    required String artistId,
    required DateTime eventDate,
    required String eventDescription,
    required int durationHours,
    required double proposedValue,
    String? observations,
  }) async {
    final body = {
      'artistId': artistId,
      'eventDate': eventDate.toIso8601String(),
      'eventDescription': eventDescription,
      'durationHours': durationHours,
      'proposedValue': proposedValue,
      if (observations != null && observations.isNotEmpty) 'observations': observations,
    };
    return _datasource.createContract(body);
  }

  @override
  Future<List<ContractListItem>> getReceivedContracts() =>
      _datasource.getReceivedContracts();

  @override
  Future<Contract?> getContractById(String id) => _datasource.getContractById(id);

  @override
  Future<void> acceptContract(String id) => _datasource.acceptContract(id);

  @override
  Future<void> rejectContract(String id) => _datasource.rejectContract(id);
}
