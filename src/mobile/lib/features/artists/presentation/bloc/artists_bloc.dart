import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/entities/artist.dart';
import '../../domain/repositories/artist_repository.dart';

part 'artists_event.dart';
part 'artists_state.dart';

class ArtistsBloc extends Bloc<ArtistsEvent, ArtistsState> {
  ArtistsBloc(this._repository) : super(const ArtistsInitial()) {
    on<ArtistsLoadRequested>(_onLoad);
    on<ArtistLoadByIdRequested>(_onLoadById);
  }

  final ArtistRepository _repository;

  Future<void> _onLoad(ArtistsLoadRequested event, Emitter<ArtistsState> emit) async {
    emit(const ArtistsLoading());
    try {
      final artists = await _repository.getArtists();
      emit(ArtistsLoaded(artists));
    } catch (e) {
      emit(ArtistsError(e.toString()));
    }
  }

  Future<void> _onLoadById(
    ArtistLoadByIdRequested event,
    Emitter<ArtistsState> emit,
  ) async {
    emit(const ArtistsLoading());
    try {
      final artist = await _repository.getArtistById(event.id);
      emit(artist != null ? ArtistDetailLoaded(artist) : const ArtistsError('Artista não encontrado'));
    } catch (e) {
      emit(ArtistsError(e.toString()));
    }
  }
}
