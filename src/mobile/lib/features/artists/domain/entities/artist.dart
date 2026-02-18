import 'package:equatable/equatable.dart';

class Artist extends Equatable {
  final String id;
  final String stageName;
  final String description;

  const Artist({
    required this.id,
    required this.stageName,
    required this.description,
  });

  @override
  List<Object?> get props => [id, stageName, description];
}
