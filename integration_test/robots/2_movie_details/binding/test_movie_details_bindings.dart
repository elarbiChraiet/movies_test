import "package:product_project/base/helpers/service_locator_helper.dart";
import "package:product_project/features/movie_details/data/datasource/remote/movie_details_remote_datasource.dart";
import "package:product_project/features/movie_details/domain/repositories/movie_details_repository.dart";
import "package:product_project/features/movie_details/domain/usecases/get_movie_details_uc.dart";
import "package:product_project/features/movie_details/presentation/bloc/movie_details_bloc.dart";

import "../mocks/test_movie_details_mocks.dart";

/// Bindings de test pour la fonctionnalité des détails de films
/// Enregistre les mocks des dépendances spécifiques aux détails de films
abstract class TestMovieDetailsBindings {
  /// Injecter tous les mocks de la fonctionnalité des détails de films
  static void inject() {
    // --- Mock de la source de données ---
    ServiceLocatorHelper.registerLazySingleton<MovieDetailsRemoteDatasource>(
      () => MockMovieDetailsRemoteDatasource(),
    );

    // --- Mock du repository ---
    ServiceLocatorHelper.registerLazySingleton<MovieDetailsRepository>(
      () => MockMovieDetailsRepository(),
    );

    // --- Mock du cas d'usage ---
    ServiceLocatorHelper.registerLazySingleton<GetMovieDetailsUseCase>(
      () => MockGetMovieDetailsUc(),
    );

    // --- Mock du Bloc ---
    ServiceLocatorHelper.registerFactory<MovieDetailsBloc>(() => MockMovieDetailsBloc());
  }
}
