import '../../domain/entities/post_model.dart';

class PostDto {
  final int userId;
  final int id;
  final String title;
  final String body;

  PostDto({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory PostDto.fromJson(Map<String, dynamic> json) {
    return PostDto(
      userId: json['userId'] ?? 0,
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'id': id,
      'title': title,
      'body': body,
    };
  }

  Post toEntity() {
    return Post(
      userId: userId,
      id: id,
      title: title,
      body: body,
    );
  }

  factory PostDto.fromEntity(Post post) {
    return PostDto(
      userId: post.userId,
      id: post.id,
      title: post.title,
      body: post.body,
    );
  }
}
