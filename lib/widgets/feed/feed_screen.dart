// lib/widgets/feed/feed_screen_simple.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import '../../model/post.dart';
import '../../model/user.dart';
import '../../providers/feed_provider.dart';
 import '../shared/shimmer_loading.dart';
import '../shared/error_widget.dart';
import 'app_bar.dart';
import 'stories_tray.dart';
import 'post_card.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  static const _pageSize = 10;
  final PagingController<int, Post> _pagingController = PagingController(
    firstPageKey: 0,
  );

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      _fetchPage(pageKey);
    });
  }

  Future<void> _fetchPage(int pageKey) async {
    try {
      final provider = context.read<FeedProvider>();
      final newItems = await provider.loadMorePosts(pageKey: pageKey);
      final isLastPage = newItems.length < _pageSize;

      if (isLastPage) {
        _pagingController.appendLastPage(newItems);
      } else {
        final nextPageKey = pageKey + 1;
        _pagingController.appendPage(newItems, nextPageKey);
      }
    } catch (error) {
      _pagingController.error = error;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<FeedProvider>(
      builder: (context, provider, child) {
        return Scaffold(
          appBar: const InstagramAppBar(),
          body: RefreshIndicator(
            onRefresh: () => Future.sync(
                  () => _pagingController.refresh(),
            ),
            color: Colors.black,
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: StoriesTray(stories: provider.stories),
                ),
                PagedSliverList<int, Post>(
                  pagingController: _pagingController,
                  builderDelegate: PagedChildBuilderDelegate<Post>(
                    // ✅ Removed SliverToBoxAdapter — these return plain widgets
                    firstPageProgressIndicatorBuilder: (_) =>
                    const ShimmerLoading(),
                    // ✅ Removed SliverToBoxAdapter wrapper
                    newPageProgressIndicatorBuilder: (_) => const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Center(
                        child: CircularProgressIndicator(
                          valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.grey),
                        ),
                      ),
                    ),
                    // ✅ Removed SliverToBoxAdapter wrapper
                    firstPageErrorIndicatorBuilder: (_) => ErrorDisplay(
                      error: _pagingController.error?.toString() ??
                          'Unknown error',
                      onRetry: () =>
                          _pagingController.retryLastFailedRequest(),
                    ),
                    itemBuilder: (context, item, index) {
                      return PostCard(
                        post: item,
                        isLiked: provider.isPostLiked(item.id),
                        isSaved: provider.isPostSaved(item.id),
                        onLike: () => provider.toggleLike(item.id),
                        onSave: () => provider.toggleSave(item.id),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _pagingController.dispose();
    super.dispose();
  }
}