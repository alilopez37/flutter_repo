import 'entities/post_model.dart';

abstract class PostRepository {
  Future<List<Post>> getPosts();
  Future<Post> createPost(String title, String body);
}
