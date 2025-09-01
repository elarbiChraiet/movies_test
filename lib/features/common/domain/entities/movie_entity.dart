import '../../../../core/api/exports.dart' show Equatable;
import '../../data/models/movie_model.dart';

class Movie extends Equatable {
  final int id;
  final String title;
  final String image;
  final String description;
  final String backdropPath;

  const Movie({
    required this.id,
    required this.title,
    required this.image,
    required this.description,
    required this.backdropPath,
  });

  factory Movie.fromModel(MovieModel model) => Movie(
    id: model.id ?? 0,
    title: model.title ?? '',
    image: model.image ?? '',
    description: model.description ?? '',
    backdropPath: model.backgroundUrl ?? '',
  );

  Movie copyWith({
    int? id,
    String? title,
    String? image,
    String? description,
    String? backdropPath,
  }) => Movie(
    id: id ?? this.id,
    title: title ?? this.title,
    image: image ?? this.image,
    description: description ?? this.description,
    backdropPath: backdropPath ?? this.backdropPath,
  );

  @override
  List<Object?> get props => [id, title, image, description, backdropPath];
}
