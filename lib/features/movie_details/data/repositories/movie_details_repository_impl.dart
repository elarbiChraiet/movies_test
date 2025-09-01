import '../../../../core/api/exports.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../../common/domain/entities/movie_entity.dart';
import '../../domain/repositories/movie_details_repository.dart';
import '../datasource/remote/movie_details_remote_datasource.dart';

class MovieDetailsRepositoryImpl implements MovieDetailsRepository {
  final MovieDetailsRemoteDatasource movieDetailsRemoteDatasource;

  MovieDetailsRepositoryImpl({required this.movieDetailsRemoteDatasource});

  @override
  Future<Either<Failure, Movie>> getMovieDetails(int movieId) async {
    try {
      final movieDetailsResponse = await movieDetailsRemoteDatasource.getMovieDetails(movieId);

      if (movieDetailsResponse == null) {
        return Left(ServerFailure());
      }

      // Map Model to Entity
      final movieDetails = Movie.fromModel(movieDetailsResponse);

      // Return as entity
      return Right(movieDetails);
    } on ServerException {
      return Left(ServerFailure());
    }
  }
}
