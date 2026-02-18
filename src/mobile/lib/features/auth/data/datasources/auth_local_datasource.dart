import 'dart:convert';
import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../../../core/constants/storage_constants.dart';
import '../../domain/entities/auth_user.dart';

abstract class AuthLocalDatasource {
  Future<void> saveUser(AuthUser user);
  Future<AuthUser?> getUser();
  Future<void> clear();
}

class AuthLocalDatasourceImpl implements AuthLocalDatasource {
  AuthLocalDatasourceImpl(this._storage);

  final FlutterSecureStorage _storage;

  @override
  Future<void> saveUser(AuthUser user) async {
    await _storage.write(key: StorageConstants.tokenKey, value: user.token);
    await _storage.write(
      key: StorageConstants.userKey,
      value: jsonEncode({
        'id': user.id,
        'name': user.name,
        'email': user.email,
        'role': user.role.name,
        'token': user.token,
      }),
    );
  }

  @override
  Future<AuthUser?> getUser() async {
    final json = await _storage.read(key: StorageConstants.userKey);
    final token = await _storage.read(key: StorageConstants.tokenKey);
    if (json == null || token == null) return null;
    try {
      final map = jsonDecode(json) as Map<String, dynamic>;

      return AuthUser(
        id: map['id'] as String,
        name: map['name'] as String,
        email: map['email'] as String,
        role: (map['role'] as String) == 'artist'
            ? UserRole.artist
            : UserRole.contractor,
        token: token,
      );
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> clear() async {
    await _storage.delete(key: StorageConstants.tokenKey);
    await _storage.delete(key: StorageConstants.userKey);
  }
}
