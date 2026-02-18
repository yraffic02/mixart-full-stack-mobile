import '../../../../core/api/api_client.dart';
import '../../domain/entities/auth_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(
    this._remote,
    this._local,
    this._apiClient,
  );

  final AuthRemoteDatasource _remote;
  final AuthLocalDatasource _local;
  final ApiClient _apiClient;

  @override
  Future<AuthUser> login(String email, String password) async {
    final model = await _remote.login(email, password);
    final user = model.toEntity();
    await _local.saveUser(user);
    _apiClient.setToken(user.token);
    return user;
  }

  /// Registra na API sem fazer login (não salva token/usuário). Após sucesso, usuário deve fazer login.
  @override
  Future<AuthUser> register({
    required String name,
    required String email,
    required String password,
    required UserRole role,
    String? stageName,
    String? description,
  }) async {
    final model = await _remote.register(
      name: name,
      email: email,
      password: password,
      role: role,
      stageName: stageName,
      description: description,
    );
    return model.toEntity();
    // Não salva user nem seta token: usuário volta para a tela de login para entrar.
  }

  @override
  Future<AuthUser?> getCurrentUser() async {
    final user = await _local.getUser();
    if (user != null) {
      _apiClient.setToken(user.token);
    }
    return user;
  }

  @override
  Future<void> logout() async {
    await _local.clear();
    _apiClient.setToken(null);
  }
}
