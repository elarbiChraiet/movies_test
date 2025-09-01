import 'package:generic_requester/generic_requester.dart';

import '../../../../../core/errors/exceptions.dart';
import '../../models/movie_list_model.dart';

abstract class MoviesRemoteDatasource {
  static const String path = "/movies";

  Future<MoviesListModel?> getMovies();
}

class MoviesRemoteDatasourceImpl extends RequestPerformer implements MoviesRemoteDatasource {
  MoviesRemoteDatasourceImpl(super.dio);

  @override
  Future<MoviesListModel?> getMovies() async {
    try {
      return await performDecodingRequest(
        debugIt: false,
        path: MoviesRemoteDatasource.path,
        method: RestfulMethods.get,
        decodableModel: MoviesListModel(),
      ).getOrNull;
    } catch (e) {
      throw ServerException(e);
    }
  }
}
