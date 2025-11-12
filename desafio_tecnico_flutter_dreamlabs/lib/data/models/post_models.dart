import '../../domain/entities/post_entity.dart';

class PostModel extends PostEntity {
  PostModel({
    required String title,
    required String body,
  }) : super(title: title, body: body);

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      title: json['title'] ?? 'Sem Título',
      body: json['body'] ?? 'Sem Conteúdo',
    );
  }
}