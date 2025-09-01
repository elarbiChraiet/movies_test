import '../../../../core/api/exports.dart' show Equatable;
import '../../../common/domain/entities/movie_entity.dart';

sealed class MoviesState extends Equatable {
  const MoviesState();

  @override
  List<Object> get props => [];
}

final class LoadingState extends MoviesState {
  const LoadingState();
}

final class SuccessState extends MoviesState {
  final List<Movie> moviesList;
  const SuccessState({required this.moviesList});

  @override
  List<Object> get props => [moviesList];
}

final class EmptyState extends MoviesState {
  const EmptyState();
}

final class ErrorState extends MoviesState {
  final String message;
  const ErrorState({required this.message});

  @override
  List<Object> get props => [message];
}
