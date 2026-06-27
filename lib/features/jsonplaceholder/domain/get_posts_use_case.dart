import 'entities/post_model.dart';
import 'post_repository.dart';

class GetPostsUseCase {
  final PostRepository repository;

  GetPostsUseCase(this.repository);

  Future<List<Post>> call() {
    return repository.getPosts();
  }
}
