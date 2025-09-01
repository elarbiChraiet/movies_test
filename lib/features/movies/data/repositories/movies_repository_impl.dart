import 'package:generic_requester/generic_requester.dart' hide ServerFailure, Failure;
import 'package:product_project/core/errors/exceptions.dart';
import 'package:product_project/core/errors/failures.dart';
import 'package:product_project/features/common/domain/entities/movie_entity.dart';
import 'package:product_project/features/movies/data/datasource/remote/movies_remote_datasource.dart';
import 'package:product_project/features/movies/domain/repositories/movies_repository.dart';

class MoviesRepositoryimpl implements MoviesRepository {
  final MoviesRemoteDatasource moviesRemoteDatasource;

  MoviesRepositoryimpl({required this.moviesRemoteDatasource});

  @override
  Future<Either<Failure, List<Movie>>> getMovies() async {
    try {
      final moviesResponse = await moviesRemoteDatasource.getMovies();
      if (moviesResponse == null || moviesResponse.movies == null) return Right([]);
      // Save to local
      // Map Models to Entities
      final movies = moviesResponse.movies!.map((model) => Movie.fromModel(model)).toList();
      // Return as entities
      return Right(movies);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
