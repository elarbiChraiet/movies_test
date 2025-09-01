import "package:product_project/core/api/exports.dart";
import "package:product_project/core/errors/failures.dart";
import "package:product_project/features/common/domain/entities/movie_entity.dart";
import "package:product_project/features/movie_details/data/datasource/remote/movie_details_remote_datasource.dart";
import "package:product_project/features/movie_details/domain/repositories/movie_details_repository.dart";
import "package:product_project/features/movie_details/domain/usecases/get_movie_details_uc.dart";
import "package:product_project/features/movie_details/presentation/bloc/movie_details_bloc.dart";
import "package:product_project/features/movie_details/presentation/bloc/movie_details_states.dart";

import "../../../../test/tools/exports.dart";
import "../../1_movies/mocks/test_movies_mocks.dart";

/// Implémentations mock pour la fonctionnalité des détails de films
/// Simule le comportement des composants réels pour les tests d'intégration
class MockMovieDetailsRemoteDatasource extends Mock implements MovieDetailsRemoteDatasource {}

class MockMovieDetailsRepository extends Mock implements MovieDetailsRepository {}

class MockGetMovieDetailsUc extends Mock implements GetMovieDetailsUseCase {
  @override
  Future<Either<Failure, Movie>> call(int movieId) async {
    return Right(MockMoviesCubit.mockMovies.first);
  }
}

class MockMovieDetailsBloc extends Mock implements MovieDetailsBloc {
  @override
  MovieDetailsState get state => MovieDetailsLoaded(MockMoviesCubit.mockMovies.first);

  @override
  Stream<MovieDetailsState> get stream => Stream.value(state);

  @override
  Future<void> close() async {}
}
