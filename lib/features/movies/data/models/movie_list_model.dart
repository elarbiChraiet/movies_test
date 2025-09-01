import 'package:generic_requester/generic_requester.dart';

import '../../../common/data/models/movie_model.dart';

class MoviesListModel extends ModelingProtocol {
  final List<MovieModel>? movies;

  MoviesListModel({this.movies});

  @override
  fromJson(json) =>
      MoviesListModel(movies: (json as List).map((e) => MovieModel.fromJson(e)).toList());
}
