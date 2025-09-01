import "package:product_project/base/helpers/service_locator_helper.dart";
import "package:product_project/features/movies/data/datasource/remote/movies_remote_datasource.dart";
import "package:product_project/features/movies/domain/repositories/movies_repository.dart";
import "package:product_project/features/movies/domain/usecases/get_movies_uc.dart";
import "package:product_project/features/movies/presentation/cubit/movies_cubit.dart";

import "../mocks/test_movies_mocks.dart";

/// Bindings de test pour la fonctionnalité des films
/// Enregistre les mocks des dépendances spécifiques aux films
abstract class TestMoviesBindings {
  /// Injecter tous les mocks de la fonctionnalité des films
  static void inject() {
    // --- Mock de la source de données ---
    ServiceLocatorHelper.registerLazySingleton<MoviesRemoteDatasource>(
      () => MockMoviesRemoteDatasource(),
    );

    // --- Mock du repository ---
    ServiceLocatorHelper.registerLazySingleton<MoviesRepository>(() => MockMoviesRepository());

    // --- Mock du cas d'usage ---
    ServiceLocatorHelper.registerLazySingleton<GetMoviesUc>(() => MockGetMoviesUc());

    // --- Mock du Cubit ---
    ServiceLocatorHelper.registerFactory<MoviesCubit>(() => MockMoviesCubit());
  }
}
