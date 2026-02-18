part of 'artists_bloc.dart';

sealed class ArtistsState extends Equatable {
  const ArtistsState();

  @override
  List<Object?> get props => [];
}

class ArtistsInitial extends ArtistsState {
  const ArtistsInitial();
}

class ArtistsLoading extends ArtistsState {
  const ArtistsLoading();
}

class ArtistsLoaded extends ArtistsState {
  const ArtistsLoaded(this.artists);

  final List<Artist> artists;

  @override
  List<Object?> get props => [artists];
}

class ArtistDetailLoaded extends ArtistsState {
  const ArtistDetailLoaded(this.artist);

  final Artist artist;

  @override
  List<Object?> get props => [artist];
}

class ArtistsError extends ArtistsState {
  const ArtistsError(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
