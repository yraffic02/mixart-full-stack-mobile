import '../entities/artist.dart';

abstract class ArtistRepository {
  Future<List<Artist>> getArtists();
  Future<Artist?> getArtistById(String id);
}
