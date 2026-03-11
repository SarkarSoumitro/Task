import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../controllers/posts_controller.dart';
import '../../../../core/theme/app_theme.dart';

class PostsView extends GetView<PostsController> {
  const PostsView({super.key});

  @override
  Widget build(BuildContext context) {
    final scrollCtrl = ScrollController();
    scrollCtrl.addListener(() {
      if (scrollCtrl.position.pixels >=
          scrollCtrl.position.maxScrollExtent - 200) {
        controller.loadMore();
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text('Posts'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: () => controller.fetchPosts(refresh: true),
          ),
        ],
      ),
      body: Obx(() {
        final status = controller.status.value;

        if (status == PostsStatus.loading && controller.posts.isEmpty) {
          return _buildShimmer();
        }

        if (status == PostsStatus.error && controller.posts.isEmpty) {
          return _buildError(context);
        }

        if (controller.posts.isEmpty) {
          return _buildEmpty(context);
        }

        return RefreshIndicator(
          color: AppTheme.primaryColor,
          onRefresh: () => controller.fetchPosts(refresh: true),
          child: ListView.builder(
            controller: scrollCtrl,
            padding: const EdgeInsets.all(16),
            itemCount: controller.posts.length + 1,
            itemBuilder: (context, index) {
              if (index == controller.posts.length) {
                return Obx(() => controller.isLoadingMore.value
                    ? const Padding(
                        padding: EdgeInsets.all(16),
                        child: Center(
                            child: CircularProgressIndicator(
                                color: AppTheme.primaryColor)))
                    : controller.hasReachedMax.value
                        ? Padding(
                            padding: const EdgeInsets.all(16),
                            child: Center(
                              child: Text('All posts loaded',
                                  style:
                                      Theme.of(context).textTheme.bodySmall),
                            ),
                          )
                        : const SizedBox.shrink());
              }

              final post = controller.posts[index];
              return _PostCard(
                key: ValueKey(post.id),
                title: post.title,
                body: post.body,
                tags: post.tags,
                views: post.views,
                likes: post.likes,
              );
            },
          ),
        );
      }),
    );
  }

  Widget _buildShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[100]!,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          height: 130,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget _buildError(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.wifi_off_rounded, size: 64, color: AppTheme.accentColor),
            const SizedBox(height: 16),
            Text('Oops! Something went wrong',
                style: Theme.of(context).textTheme.titleMedium,
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(controller.errorMessage.value,
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => controller.fetchPosts(),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.article_outlined, size: 72, color: Colors.grey),
          const SizedBox(height: 16),
          Text('No posts found', style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  final String title;
  final String body;
  final List<String> tags;
  final int views;
  final int likes;

  const _PostCard({
    super.key,
    required this.title,
    required this.body,
    required this.tags,
    required this.views,
    required this.likes,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: theme.textTheme.titleMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 8),
              Text(body,
                  style: theme.textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis),
              const SizedBox(height: 12),
              if (tags.isNotEmpty)
                Wrap(
                  spacing: 6,
                  children: tags
                      .take(3)
                      .map((tag) => Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 3),
                            decoration: BoxDecoration(
                              color: AppTheme.primaryColor.withAlpha(20),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text('#$tag',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: AppTheme.primaryColor,
                                  fontWeight: FontWeight.w500,
                                )),
                          ))
                      .toList(),
                ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.remove_red_eye_outlined,
                      size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('$views', style: theme.textTheme.bodySmall),
                  const SizedBox(width: 12),
                  const Icon(Icons.thumb_up_outlined,
                      size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text('$likes', style: theme.textTheme.bodySmall),
                ],
              ),
            ],
          ),
        ),
    );
  }
}
