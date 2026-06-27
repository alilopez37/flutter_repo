import 'entities/post_model.dart';
import 'post_repository.dart';

class CreatePostUseCase {
  final PostRepository repository;

  CreatePostUseCase(this.repository);

  Future<Post> call(String title, String body) {
    return repository.createPost(title, body);
  }
}
