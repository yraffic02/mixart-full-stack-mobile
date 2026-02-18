part of 'artists_bloc.dart';

sealed class ArtistsEvent extends Equatable {
  const ArtistsEvent();

  @override
  List<Object?> get props => [];
}

class ArtistsLoadRequested extends ArtistsEvent {
  const ArtistsLoadRequested();
}

class ArtistLoadByIdRequested extends ArtistsEvent {
  const ArtistLoadByIdRequested(this.id);

  final String id;

  @override
  List<Object?> get props => [id];
}
