import '../../domain/entities/post_model.dart';
import '../../domain/post_repository.dart';
import '../datasource/post_service.dart';

class PostRepositoryImpl implements PostRepository {
  final PostService service;

  PostRepositoryImpl(this.service);

  @override
  Future<List<Post>> getPosts() async {
    final postDtos = await service.fetchPosts();
    return postDtos.map((dto) => dto.toEntity()).toList();
  }

  @override
  Future<Post> createPost(String title, String body) async {
    final postDto = await service.createPost(title, body);
    return postDto.toEntity();
  }
}
