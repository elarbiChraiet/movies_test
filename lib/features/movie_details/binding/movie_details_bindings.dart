import '../../../app/binding/app_bindings.dart';
import '../../../base/dependencies/dependencies.dart';
import '../../../base/helpers/service_locator_helper.dart';
import '../data/datasource/remote/movie_details_remote_datasource.dart';
import '../data/repositories/movie_details_repository_impl.dart';
import '../domain/repositories/movie_details_repository.dart';
import '../domain/usecases/get_movie_details_uc.dart';
import '../presentation/bloc/movie_details_bloc.dart';

class MovieDetailsBindings extends Dependencies {
  @override
  void inject() {
    // --- Datasource ---
    ServiceLocatorHelper.registerLazySingleton<MovieDetailsRemoteDatasource>(
      () => MovieDetailsRemoteDatasourceImpl(sl()),
    );

    // --- Repository ---
    ServiceLocatorHelper.registerLazySingleton<MovieDetailsRepository>(
      () => MovieDetailsRepositoryImpl(movieDetailsRemoteDatasource: sl()),
    );

    // --- Usecase ---
    ServiceLocatorHelper.registerLazySingleton<GetMovieDetailsUseCase>(
      () => GetMovieDetailsUseCase(sl()),
    );

    // --- Bloc ---
    ServiceLocatorHelper.registerFactory<MovieDetailsBloc>(
      () => MovieDetailsBloc(getMovieDetailsUseCase: sl()),
    );
  }
}
