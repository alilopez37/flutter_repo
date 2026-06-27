import 'package:get_it/get_it.dart';
import '../data/repositories/post_repository_impl.dart';
import '../data/datasource/post_service.dart';
import '../domain/create_post_use_case.dart';
import '../domain/get_posts_use_case.dart';
import '../domain/post_repository.dart';
import '../presentation/provider/post_provider.dart';

final sl = GetIt.instance;

void initJsonPlaceholder() {

  // Provider
  sl.registerFactory(
    () => PostProvider(
      getPostsUseCase: sl(),
      createPostUseCase: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetPostsUseCase(sl()));
  sl.registerLazySingleton(() => CreatePostUseCase(sl()));

  // Repository
  sl.registerLazySingleton<PostRepository>(
    () => PostRepositoryImpl(sl()),
  );

  // Data sources
  sl.registerLazySingleton(() => PostService(client: sl()));
}
