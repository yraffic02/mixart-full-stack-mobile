import '../../domain/entities/auth_user.dart';

class AuthResponseModel {
  final String token;
  final String name;
  final String email;
  final String role;
  final String userId;

  AuthResponseModel({
    required this.token,
    required this.name,
    required this.email,
    required this.role,
    required this.userId,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    // Suporta camelCase e PascalCase (API .NET)
    String read(String key) {
      final camel = key[0].toLowerCase() + key.substring(1);
      return (json[key] ?? json[camel])?.toString() ?? '';
    }

    return AuthResponseModel(
      token: read('Token'),
      name: read('Name'),
      email: read('Email'),
      role: read('Role'),
      userId: read('UserId'),
    );
  }

  AuthUser toEntity() {
    if (token.isEmpty || userId.isEmpty) {
      throw FormatException('Resposta de login inválida: token ou userId vazios');
    }
    return AuthUser(
      id: userId,
      name: name,
      email: email,
      role: role.toUpperCase() == 'ARTIST' ? UserRole.artist : UserRole.contractor,
      token: token,
    );
  }
}
