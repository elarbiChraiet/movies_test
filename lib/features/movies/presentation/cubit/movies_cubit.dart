import '../../../../base/bloc/exports.dart';
import '../../domain/usecases/get_movies_uc.dart';
import 'movies_state.dart';

class MoviesCubit extends Cubit<MoviesState> {
  final GetMoviesUc getMoviesUc;

  MoviesCubit({required this.getMoviesUc}) : super(const LoadingState()) {
    loadMovies();
  }

  /// Méthode interne pour gérer la récupération des films
  Future<void> _fetchMovies({bool showLoading = true, String? errorMessage}) async {
    if (showLoading) emit(const LoadingState());

    final result = await getMoviesUc.call();

    result.fold(
      (failure) => emit(ErrorState(message: errorMessage ?? 'Error loading movies')),
      (movies) => emit(movies.isEmpty ? const EmptyState() : SuccessState(moviesList: movies)),
    );
  }

  /// Chargement initial
  Future<void> loadMovies() => _fetchMovies();

  /// Refresh (pull-to-refresh)
  Future<void> refreshMovies() =>
      _fetchMovies(showLoading: false, errorMessage: 'Error refreshing movies');
}
