import '../../../../core/api/exports.dart';
import '../../../../core/errors/failures.dart';
import '../../../common/domain/entities/movie_entity.dart';
import '../repositories/movie_details_repository.dart';

class GetMovieDetailsUseCase {
  final MovieDetailsRepository repository;

  GetMovieDetailsUseCase(this.repository);

  Future<Either<Failure, Movie>> call(int movieId) async {
    return await repository.getMovieDetails(movieId);
  }
}
