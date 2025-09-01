import 'package:generic_requester/generic_requester.dart';

import '../../../../../core/errors/exceptions.dart';
import '../../../../common/data/models/movie_model.dart';

abstract class MovieDetailsRemoteDatasource {
  static const String path = "/movies";

  Future<MovieModel?> getMovieDetails(int movieId);
}

class MovieDetailsRemoteDatasourceImpl extends RequestPerformer
    implements MovieDetailsRemoteDatasource {
  MovieDetailsRemoteDatasourceImpl(super.dio);

  @override
  Future<MovieModel?> getMovieDetails(int movieId) async {
    try {
      return await performDecodingRequest(
        debugIt: true,
        method: RestfulMethods.get,
        path: "${MovieDetailsRemoteDatasource.path}/$movieId",
        decodableModel: MovieModel(),
        mockIt: false,
        mockingData: {
          'id': movieId,
          'title': 'Elarbi CHRAEIT',
          'description':
              '💻 Développeur Mobile Senior | Android | Flutter | Architecte d’Applications Mobiles Passionné par l’innovation et le développement mobile, j’ai plus de 8 années d’expérience dans la conception, le développement et l’optimisation d’applications mobiles performantes sous Android (Kotlin, Java) et Flutter. Mon expertise couvre l’ensemble du cycle de développement, de l’architecture logicielle à la publication sur les stores.',
          'rating': 4.5,
          'backgroundUrl':
              'https://media.licdn.com/dms/image/v2/D5603AQF68-4AsU6uLA/profile-displayphoto-shrink_200_200/profile-displayphoto-shrink_200_200/0/1677018169721?e=2147483647&v=beta&t=Qb3tywy_QO3rBuNcbrsZ8dHIbVvWtbaXnAUbIOI4aVA',
          'image':
              'https://media.licdn.com/dms/image/v2/D5603AQF68-4AsU6uLA/profile-displayphoto-shrink_200_200/profile-displayphoto-shrink_200_200/0/1677018169721?e=2147483647&v=beta&t=Qb3tywy_QO3rBuNcbrsZ8dHIbVvWtbaXnAUbIOI4aVA',
          'category': 'Action',
        },
      ).getOrNull;
    } catch (e) {
      throw ServerException(e);
    }
  }
}
