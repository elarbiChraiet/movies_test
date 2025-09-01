import 'package:generic_requester/generic_requester.dart' hide Failure;

import '../../../../core/errors/failures.dart';
import '../../../common/domain/entities/movie_entity.dart';

abstract class MoviesRepository {
  Future<Either<Failure, List<Movie>>> getMovies();
}
