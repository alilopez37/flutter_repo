import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../../../core/config/env_config.dart';
import '../models/post_dto.dart';

class PostService {
  final http.Client client;

  PostService({required this.client});

  Future<List<PostDto>> fetchPosts() async {
    final response = await client.get(
      Uri.parse('${EnvConfig.jsonPlaceholderBaseUrl}/posts'),
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) => PostDto.fromJson(item)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
  }

  Future<PostDto> createPost(String title, String body) async {
    final response = await client.post(
      Uri.parse('${EnvConfig.jsonPlaceholderBaseUrl}/posts'),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(<String, String>{
        'title': title,
        'body': body,
        'userId': '1',
      }),
    );

    if (response.statusCode == 201) {
      return PostDto.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create post');
    }
  }
}
