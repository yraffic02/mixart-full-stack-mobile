import '../../../../core/api/api_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../../domain/entities/auth_user.dart';
import '../models/auth_response_model.dart';

abstract class AuthRemoteDatasource {
  Future<AuthResponseModel> login(String email, String password);
  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
    required UserRole role,
    String? stageName,
    String? description,
  });
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  AuthRemoteDatasourceImpl(this._api);

  final ApiClient _api;

  @override
  Future<AuthResponseModel> login(String email, String password) async {
    final data = await _api.post(
      ApiConstants.loginPath,
      data: {'email': email, 'password': password},
    ) as Map<String, dynamic>;
    return AuthResponseModel.fromJson(data);
  }

  @override
  Future<AuthResponseModel> register({
    required String name,
    required String email,
    required String password,
    required UserRole role,
    String? stageName,
    String? description,
  }) async {
    final body = <String, dynamic>{
      'name': name,
      'email': email,
      'password': password,
      'role': role.index,
    };
    if (stageName != null && stageName.isNotEmpty) body['stageName'] = stageName;
    if (description != null && description.isNotEmpty) body['description'] = description;
    final data = await _api.post(
      ApiConstants.registerPath,
      data: body,
    ) as Map<String, dynamic>;
    return AuthResponseModel.fromJson(data);
  }
}
