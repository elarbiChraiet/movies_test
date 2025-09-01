import '../../../../base/bloc/exports.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/usecases/get_movie_details_uc.dart';
import 'movie_details_events.dart';
import 'movie_details_states.dart';

class MovieDetailsBloc extends Bloc<MovieDetailsEvent, MovieDetailsState> {
  final GetMovieDetailsUseCase getMovieDetailsUseCase;

  MovieDetailsBloc({required this.getMovieDetailsUseCase}) : super(MovieDetailsInitial()) {
    on<GetMovieDetails>(_getMovieDetails);
  }

  Future<void> _getMovieDetails(GetMovieDetails event, Emitter<MovieDetailsState> emit) async {
    emit(MovieDetailsLoading());

    final result = await getMovieDetailsUseCase(event.movieId);

    result.fold(
      (failure) {
        if (failure is ServerFailure) {
          emit(const MovieDetailsError('Server error occurred'));
        } else {
          emit(const MovieDetailsError('An unexpected error occurred'));
        }
      },
      (movieDetails) {
        emit(MovieDetailsLoaded(movieDetails));
      },
    );
  }
}
