import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:instaclone/providers/feed_provider.dart';
import 'package:instaclone/widgets/stories_tray.dart';
import 'package:instaclone/widgets/post_card.dart';
import 'package:instaclone/widgets/shimmer_post_card.dart';
import 'package:instaclone/utils/responsive_helper.dart';

class HomeFeedScreen extends StatefulWidget {
  const HomeFeedScreen({super.key});

  @override
  State<HomeFeedScreen> createState() => _HomeFeedScreenState();
}

class _HomeFeedScreenState extends State<HomeFeedScreen> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    // Implement lazy loading trigger
    // If we are close to the bottom, trigger pagination
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 1000) {
      context.read<FeedProvider>().loadMorePosts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(
              floating: true,
              pinned: false,
              snap: true,
              title: Text(
                'Instagram',
                style: TextStyle(
                  fontFamily: 'Cursive',
                  fontSize: ResponsiveHelper.scaleV(context, 32),
                  fontWeight: FontWeight.bold,
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.favorite_border),
                  onPressed: () {},
                ),
                IconButton(
                  icon: const Icon(Icons.chat_bubble_outline),
                  onPressed: () {},
                ),
              ],
            ),
            const SliverToBoxAdapter(child: StoriesTray()),
            const SliverToBoxAdapter(child: Divider(height: 1, thickness: 0.5)),
            Consumer<FeedProvider>(
              builder: (context, feedProvider, child) {
                if (feedProvider.isLoading) {
                  return SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) => const ShimmerPostCard(),
                      childCount: 3,
                    ),
                  );
                }

                return SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      if (index == feedProvider.posts.length) {
                        return feedProvider.isPaginating
                            ? Center(
                              child: Padding(
                                padding: ResponsiveHelper.all(context, 16.0),
                                child: const CircularProgressIndicator(),
                              ),
                            )
                            : const SizedBox.shrink();
                      }

                      final post = feedProvider.posts[index];
                      return PostCard(post: post);
                    },
                    childCount:
                        feedProvider.posts.length +
                        1, // +1 for the loading indicator at bottom
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
