import '../../domain/entities/artist.dart';

class ArtistModel extends Artist {
  const ArtistModel({
    required super.id,
    required super.stageName,
    required super.description,
  });

  factory ArtistModel.fromJson(Map<String, dynamic> json) {
    return ArtistModel(
      id: json['id'] as String,
      stageName: json['stageName'] as String,
      description: json['description'] as String? ?? '',
    );
  }
}
