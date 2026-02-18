import '../../../../core/api/api_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/contract_model.dart';

abstract class ContractRemoteDatasource {
  Future<ContractModel> createContract(Map<String, dynamic> body);
  Future<List<ContractListItemModel>> getReceivedContracts();
  Future<ContractModel?> getContractById(String id);
  Future<void> acceptContract(String id);
  Future<void> rejectContract(String id);
}

class ContractRemoteDatasourceImpl implements ContractRemoteDatasource {
  ContractRemoteDatasourceImpl(this._api);

  final ApiClient _api;

  @override
  Future<ContractModel> createContract(Map<String, dynamic> body) async {
    final data = await _api.post(
      ApiConstants.contractsPath,
      data: body,
    ) as Map<String, dynamic>;
    return ContractModel.fromJson(data);
  }

  @override
  Future<List<ContractListItemModel>> getReceivedContracts() async {
    final data = await _api.get('${ApiConstants.contractsPath}/received') as List<dynamic>;
    return data
        .map((e) => ContractListItemModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ContractModel?> getContractById(String id) async {
    final data = await _api.get(ApiConstants.contractById(id)) as Map<String, dynamic>?;
    return data == null ? null : ContractModel.fromJson(data);
  }

  @override
  Future<void> acceptContract(String id) async {
    await _api.put(ApiConstants.contractAccept(id));
  }

  @override
  Future<void> rejectContract(String id) async {
    await _api.put(ApiConstants.contractReject(id));
  }
}
