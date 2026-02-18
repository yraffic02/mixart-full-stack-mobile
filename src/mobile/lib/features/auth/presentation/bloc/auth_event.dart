part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthCheckRequested extends AuthEvent {
  const AuthCheckRequested();
}

class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested({required this.email, required this.password});

  final String email;
  final String password;

  @override
  List<Object?> get props => [email, password];
}

class AuthRegisterRequested extends AuthEvent {
  const AuthRegisterRequested({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
    this.stageName,
    this.description,
  });

  final String name;
  final String email;
  final String password;
  final UserRole role;
  final String? stageName;
  final String? description;

  @override
  List<Object?> get props => [name, email, password, role, stageName, description];
}

class AuthRegistrationSuccessHandled extends AuthEvent {
  const AuthRegistrationSuccessHandled();
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}
