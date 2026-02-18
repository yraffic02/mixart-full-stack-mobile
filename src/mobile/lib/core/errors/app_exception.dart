import 'package:equatable/equatable.dart';

sealed class AppException extends Equatable implements Exception {
  final String message;

  const AppException(this.message);

  @override
  List<Object?> get props => [message];
}

class NetworkException extends AppException {
  const NetworkException([super.message = 'Erro de conexão. Verifique sua internet.']);
}

class UnauthorizedException extends AppException {
  const UnauthorizedException([super.message = 'Sessão expirada. Faça login novamente.']);
}

class ServerException extends AppException {
  const ServerException([super.message = 'Erro no servidor. Tente mais tarde.']);
}

class ValidationException extends AppException {
  const ValidationException([super.message = 'Dados inválidos.']);
}
