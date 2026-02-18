import '../../domain/entities/artist.dart';
import '../../domain/repositories/artist_repository.dart';
import '../datasources/artist_remote_datasource.dart';

class ArtistRepositoryImpl implements ArtistRepository {
  ArtistRepositoryImpl(this._datasource);

  final ArtistRemoteDatasource _datasource;

  @override
  Future<List<Artist>> getArtists() => _datasource.getArtists();

  @override
  Future<Artist?> getArtistById(String id) => _datasource.getArtistById(id);
}
