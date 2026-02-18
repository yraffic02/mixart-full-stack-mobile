import '../entities/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser> login(String email, String password);
  Future<AuthUser> register({
    required String name,
    required String email,
    required String password,
    required UserRole role,
    String? stageName,
    String? description,
  });
  Future<AuthUser?> getCurrentUser();
  Future<void> logout();
}
