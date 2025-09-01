import 'package:generic_requester/generic_requester.dart';

class MovieModel extends ModelingProtocol {
  final int? id;
  final String? title;
  final String? description;
  final String? image;
  final String? category;
  final String? backgroundUrl;

  const MovieModel({
    this.id,
    this.title,
    this.description,
    this.image,
    this.category,
    this.backgroundUrl,
  });

  @override
  fromJson(json) => MovieModel.fromJson(json);

  factory MovieModel.fromJson(Map<String, dynamic> json) => MovieModel(
    id: json['id'] as int?,
    title: json['title'] as String?,
    description: json['description'] as String?,
    image: json['image'] as String?,
    category: json['category'] as String?,
    backgroundUrl: json['backgroundUrl'] as String?,
  );
}
