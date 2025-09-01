import 'package:generic_requester/generic_requester.dart' hide Failure;

import '../../../../core/errors/failures.dart';
import '../../../common/domain/entities/movie_entity.dart';
import '../repositories/movies_repository.dart';

class GetMoviesUc {
  final MoviesRepository moviesRepository;
  GetMoviesUc(this.moviesRepository);

  Future<Either<Failure, List<Movie>>> call() async => await moviesRepository.getMovies();
}
