import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/post_provider.dart';
import '../widgets/add_post_dialog.dart';
import '../widgets/post_card.dart';
import '../widgets/posts_error_widget.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PostProvider>().loadPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: const Text('JSONPlaceholder Posts'),
        elevation: 0,
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).colorScheme.onSurface,
      ),
      body: Consumer<PostProvider>(
        builder: (context, provider, child) {
          switch (provider.state) {
            case PostsState.initial:
            case PostsState.loading:
              return const Center(child: CircularProgressIndicator());
            case PostsState.error:
              return PostsErrorWidget(
                error: provider.error ?? 'Unknown error',
                onRetry: () => provider.loadPosts(),
              );
            case PostsState.loaded:
              if (provider.posts.isEmpty) {
                return const Center(
                  child: Text('No posts found'),
                );
              }
              return RefreshIndicator(
                onRefresh: () => provider.loadPosts(),
                child: ListView.builder(
                  itemCount: provider.posts.length,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemBuilder: (context, index) {
                    final post = provider.posts[index];
                    return PostCard(post: post);
                  },
                ),
              );
          }
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddPostDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('New Post'),
      ),
    );
  }

  void _showAddPostDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => const AddPostDialog(),
    );
  }
}
