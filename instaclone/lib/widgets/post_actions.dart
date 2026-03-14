import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:instaclone/models/post.dart';
import 'package:instaclone/providers/feed_provider.dart';
import 'package:instaclone/utils/responsive_helper.dart';

class PostActions extends StatelessWidget {
  final Post post;

  const PostActions({super.key, required this.post});

  void _showUnimplementedSnackbar(BuildContext context, String action) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$action functionality not implemented yet.'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ResponsiveHelper.symetric(context, h: 4.0, v: 4.0),
      child: Consumer<FeedProvider>(
        builder: (context, provider, child) {
          // Get the reactive post to observe changes instantly
          final reactivePost = provider.posts.firstWhere(
            (p) => p.id == post.id,
            orElse: () => post,
          );

          return Row(
            children: [
              // Like Button
              IconButton(
                icon: Icon(
                  reactivePost.isLiked ? Icons.favorite : Icons.favorite_border,
                  color:
                      reactivePost.isLiked
                          ? Colors.red
                          : Theme.of(context).iconTheme.color,
                  size: ResponsiveHelper.scaleV(context, 26),
                ),
                onPressed: () {
                  provider.toggleLike(reactivePost.id);
                },
              ),

              // Comment Button
              IconButton(
                icon: Icon(
                  Icons.chat_bubble_outline,
                  size: ResponsiveHelper.scaleV(context, 24),
                ),
                onPressed: () => _showUnimplementedSnackbar(context, 'Comment'),
              ),

              // Share Button
              IconButton(
                icon: Icon(
                  Icons.send_outlined,
                  size: ResponsiveHelper.scaleV(context, 24),
                ),
                onPressed: () => _showUnimplementedSnackbar(context, 'Share'),
              ),

              const Spacer(),

              // Save Button
              IconButton(
                icon: Icon(
                  reactivePost.isSaved ? Icons.bookmark : Icons.bookmark_border,
                  color: Theme.of(context).iconTheme.color,
                  size: ResponsiveHelper.scaleV(context, 26),
                ),
                onPressed: () {
                  provider.toggleSave(reactivePost.id);
                },
              ),
            ],
          );
        },
      ),
    );
  }
}
