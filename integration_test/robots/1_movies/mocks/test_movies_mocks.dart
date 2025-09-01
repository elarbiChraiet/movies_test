import "package:product_project/core/api/exports.dart";
import "package:product_project/core/errors/failures.dart";
import "package:product_project/features/common/domain/entities/movie_entity.dart";
import "package:product_project/features/movies/data/datasource/remote/movies_remote_datasource.dart";
import "package:product_project/features/movies/domain/repositories/movies_repository.dart";
import "package:product_project/features/movies/domain/usecases/get_movies_uc.dart";
import "package:product_project/features/movies/presentation/cubit/movies_cubit.dart";
import "package:product_project/features/movies/presentation/cubit/movies_state.dart";

import "../../../../test/tools/exports.dart";

/// Implémentations mock pour la fonctionnalité des films
/// Simule le comportement des composants réels pour les tests d'intégration
class MockMoviesRemoteDatasource extends Mock implements MoviesRemoteDatasource {}

class MockMoviesRepository extends Mock implements MoviesRepository {}

class MockGetMoviesUc extends Mock implements GetMoviesUc {
  @override
  Future<Either<Failure, List<Movie>>> call() async => Right(MockMoviesCubit.mockMovies);
}

class MockMoviesCubit extends Mock implements MoviesCubit {
  /// Nombre de films disponibles pour les tests
  static int moviesCount = mockMovies.length;

  @override
  MoviesState get state => SuccessState(moviesList: mockMovies);

  @override
  Stream<MoviesState> get stream => Stream.value(state);

  @override
  Future<void> close() async {}

  // Données mock pour les tests
  static final List<Movie> mockMovies = [
    const Movie(
      id: 1,
      title: 'The lives of others',
      image: 'https://pushkinpress.com/wp-content/uploads/2024/09/getimage-296-768x1181.jpeg',
      description: 'Drama',
      backdropPath: 'https://via.placeholder.com/500x300/FF0000/FFFFFF?text=Backdrop+1',
    ),
    const Movie(
      id: 2,
      title: 'Shawshank Redemption',
      image:
          'https://s3.amazonaws.com/nightjarprod/content/uploads/sites/130/2024/05/18171642/3bhkrj58Vtu7enYsRolD1fZdja1.jpg',
      description: 'Drama',
      backdropPath: 'https://via.placeholder.com/500x300/00FF00/FFFFFF?text=Backdrop+2',
    ),
    const Movie(
      id: 3,
      title: 'The Godfather',
      image:
          'https://m.media-amazon.com/images/M/MV5BNTYxOTYyMzE3NV5BMl5BanBnXkFtZTcwOTMxNDY3Mw@@._V1_.jpg',
      description: 'Crime',
      backdropPath: 'https://via.placeholder.com/500x300/0000FF/FFFFFF?text=Backdrop+3',
    ),
  ];
}
