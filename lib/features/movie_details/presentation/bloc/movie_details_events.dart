import 'package:generic_requester/generic_requester.dart' show Equatable;

sealed class MovieDetailsEvent extends Equatable {
  const MovieDetailsEvent();

  @override
  List<Object> get props => [];
}

class GetMovieDetails extends MovieDetailsEvent {
  final int movieId;

  const GetMovieDetails({required this.movieId});

  @override
  List<Object> get props => [movieId];
}
