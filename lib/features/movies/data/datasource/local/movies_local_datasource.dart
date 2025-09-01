import '../../../../common/data/models/movie_model.dart';

abstract class MoviesLocalDatasource {
  Future<List<MovieModel>?> getMovies();
  Future<void> saveMovies(List<MovieModel> movies);
  Future<void> clearAllMovies();
}

class MoviesLocalDatasourceImp implements MoviesLocalDatasource {
  List<MovieModel> _movies = [];
  @override
  Future<void> clearAllMovies() async {
    _movies = [];
  }

  @override
  Future<List<MovieModel>?> getMovies() async {
    return _movies;
  }

  @override
  Future<void> saveMovies(List<MovieModel> movies) async {
    _movies = movies;
  }
}
