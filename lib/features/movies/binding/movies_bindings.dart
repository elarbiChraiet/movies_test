import '../../../app/binding/app_bindings.dart';
import '../../../base/dependencies/dependencies.dart';
import '../../../base/helpers/service_locator_helper.dart';
import '../data/datasource/remote/movies_remote_datasource.dart';
import '../data/repositories/movies_repository_impl.dart';
import '../domain/repositories/movies_repository.dart';
import '../domain/usecases/get_movies_uc.dart';
import '../presentation/cubit/movies_cubit.dart';

class MoviesBindings extends Dependencies {
  @override
  void inject() {
    // --- Datasource ---
    ServiceLocatorHelper.registerLazySingleton<MoviesRemoteDatasource>(
      () => MoviesRemoteDatasourceImpl(sl()),
    );

    // --- Repository ---
    ServiceLocatorHelper.registerLazySingleton<MoviesRepository>(
      () => MoviesRepositoryimpl(moviesRemoteDatasource: sl()),
    );

    // --- Usecase ---
    ServiceLocatorHelper.registerLazySingleton<GetMoviesUc>(() => GetMoviesUc(sl()));

    // --- Cubit ---
    ServiceLocatorHelper.registerFactory<MoviesCubit>(() => MoviesCubit(getMoviesUc: sl()));
  }
}
