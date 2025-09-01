import '../../../../core/api/exports.dart';
import '../../../../core/errors/failures.dart';
import '../../../common/domain/entities/movie_entity.dart';

abstract class MovieDetailsRepository {
  Future<Either<Failure, Movie>> getMovieDetails(int movieId);
}
