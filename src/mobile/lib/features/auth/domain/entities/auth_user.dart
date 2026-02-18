import 'package:equatable/equatable.dart';

enum UserRole { artist, contractor }

class AuthUser extends Equatable {
  final String id;
  final String name;
  final String email;
  final UserRole role;
  final String token;

  const AuthUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.token,
  });

  bool get isArtist => role == UserRole.artist;
  bool get isContractor => role == UserRole.contractor;

  @override
  List<Object?> get props => [id, name, email, role, token];
}

// Fix typo - UserContractor should be UserRole.contractor