import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:instaclone/models/post.dart';
import 'package:instaclone/providers/feed_provider.dart';
import 'package:instaclone/widgets/post_media.dart';
import 'package:instaclone/widgets/post_actions.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:instaclone/utils/responsive_helper.dart';

class PostCard extends StatelessWidget {
  final Post post;

  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _PostHeader(post: post),
        PostMedia(post: post),
        PostActions(post: post),
        _PostCaption(post: post),
        SizedBox(height: ResponsiveHelper.scaleV(context, 16)),
      ],
    );
  }
}

class _PostHeader extends StatelessWidget {
  final Post post;

  const _PostHeader({required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ResponsiveHelper.symetric(context, h: 12.0, v: 8.0),
      child: Row(
        children: [
          Container(
            padding: ResponsiveHelper.all(
              context,
              2,
            ), // Gradient border spacing
            decoration:
                post.user.hasStory
                    ? const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFFEDA75),
                          Color(0xFFD62976),
                          Color(0xFF4F5BD5),
                        ],
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                      ),
                    )
                    : null,
            child: Container(
              padding: ResponsiveHelper.all(context, 1.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).scaffoldBackgroundColor,
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: post.user.profileImageUrl,
                  width: ResponsiveHelper.scaleV(context, 32),
                  height: ResponsiveHelper.scaleV(context, 32),
                  fit: BoxFit.cover,
                  placeholder:
                      (context, url) => Container(color: Colors.grey[200]),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
          ),
          SizedBox(width: ResponsiveHelper.scaleV(context, 10)),
          Expanded(
            child: Text(
              post.user.username,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: ResponsiveHelper.scaleV(context, 13),
              ),
            ),
          ),
          IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: const Icon(Icons.more_horiz),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _PostCaption extends StatelessWidget {
  final Post post;

  const _PostCaption({required this.post});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ResponsiveHelper.symetric(context, h: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Likes count
          Consumer<FeedProvider>(
            builder: (context, provider, child) {
              // Get latest post state from provider to ensure reactivity
              final currentPost = provider.posts.firstWhere(
                (p) => p.id == post.id,
                orElse: () => post,
              );
              final displayLikes =
                  currentPost.likesCount + (currentPost.isLiked ? 1 : 0);
              return Text(
                '${displayLikes.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]},')} likes',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: ResponsiveHelper.scaleV(context, 13),
                ),
              );
            },
          ),
          SizedBox(height: ResponsiveHelper.scaleV(context, 4)),
          // Caption
          RichText(
            text: TextSpan(
              style: TextStyle(
                color: Theme.of(context).textTheme.bodyMedium?.color,
                fontSize: ResponsiveHelper.scaleV(context, 13),
              ),
              children: [
                TextSpan(
                  text: '${post.user.username} ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: post.caption),
              ],
            ),
          ),
          SizedBox(height: ResponsiveHelper.scaleV(context, 4)),
          // Timestamp
          Text(
            timeago.format(post.timestamp),
            style: TextStyle(
              color: Colors.grey,
              fontSize: ResponsiveHelper.scaleV(context, 11),
            ),
          ),
        ],
      ),
    );
  }
}
