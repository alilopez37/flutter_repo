import 'package:flutter/material.dart';
import '../../domain/create_post_use_case.dart';
import '../../domain/get_posts_use_case.dart';
import '../../domain/entities/post_model.dart';

enum PostsState { initial, loading, loaded, error }

class PostProvider with ChangeNotifier {
  final GetPostsUseCase getPostsUseCase;
  final CreatePostUseCase createPostUseCase;

  PostProvider({
    required this.getPostsUseCase,
    required this.createPostUseCase,
  });

  List<Post> _posts = [];
  PostsState _state = PostsState.initial;
  String? _error;

  List<Post> get posts => _posts;
  PostsState get state => _state;
  String? get error => _error;

  Future<void> loadPosts() async {
    _state = PostsState.loading;
    _error = null;
    notifyListeners();

    try {
      _posts = await getPostsUseCase();
      _state = PostsState.loaded;
    } catch (e) {
      _error = e.toString();
      _state = PostsState.error;
    } finally {
      notifyListeners();
    }
  }

  Future<void> addPost(String title, String body) async {

    try {
      final newPost = await createPostUseCase(title, body);
      _posts.insert(0, newPost);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    }
  }
}
