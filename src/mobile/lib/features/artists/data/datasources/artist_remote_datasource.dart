import '../../../../core/api/api_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../models/artist_model.dart';

abstract class ArtistRemoteDatasource {
  Future<List<ArtistModel>> getArtists();
  Future<ArtistModel?> getArtistById(String id);
}

class ArtistRemoteDatasourceImpl implements ArtistRemoteDatasource {
  ArtistRemoteDatasourceImpl(this._api);

  final ApiClient _api;

  @override
  Future<List<ArtistModel>> getArtists() async {
    final data = await _api.get(ApiConstants.artistsPath) as List<dynamic>;
    return data
        .map((e) => ArtistModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ArtistModel?> getArtistById(String id) async {
    final data = await _api.get(ApiConstants.artistById(id)) as Map<String, dynamic>?;
    return data == null ? null : ArtistModel.fromJson(data);
  }
}
