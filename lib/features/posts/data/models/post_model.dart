import '../../domain/entities/post_entity.dart';

class PostModel extends PostEntity {
  const PostModel({
    required super.id,
    required super.title,
    required super.body,
    required super.userId,
    required super.tags,
    required super.views,
    required super.likes,
    required super.dislikes,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    final reactions = json['reactions'];
    int likes = 0;
    int dislikes = 0;

    if (reactions is Map) {
      likes = (reactions['likes'] as int?) ?? 0;
      dislikes = (reactions['dislikes'] as int?) ?? 0;
    }

    return PostModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      body: json['body'] as String? ?? '',
      userId: json['userId'] as int? ?? 0,
      tags: (json['tags'] as List<dynamic>?)?.map((e) => e.toString()).toList() ?? [],
      views: json['views'] as int? ?? 0,
      likes: likes,
      dislikes: dislikes,
    );
  }
}
