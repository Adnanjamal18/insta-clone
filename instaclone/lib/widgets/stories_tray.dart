import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:instaclone/providers/feed_provider.dart';
import 'package:instaclone/models/user.dart';
import 'package:instaclone/utils/responsive_helper.dart';

class StoriesTray extends StatelessWidget {
  const StoriesTray({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<FeedProvider>(
      builder: (context, provider, child) {
        if (provider.stories.isEmpty) {
          return const SizedBox(height: 105); // Placeholder height
        }

        return SizedBox(
          height: ResponsiveHelper.scaleV(context, 105),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: provider.stories.length + 1, // +1 for "Your Story"
            itemBuilder: (context, index) {
              if (index == 0) {
                return const _YourStoryItem();
              }
              final user = provider.stories[index - 1];
              return _StoryItem(user: user);
            },
          ),
        );
      },
    );
  }
}

class _YourStoryItem extends StatelessWidget {
  const _YourStoryItem();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ResponsiveHelper.symetric(context, h: 8.0, v: 8.0),
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: ResponsiveHelper.scaleV(context, 68),
                height: ResponsiveHelper.scaleV(context, 68),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: const DecorationImage(
                    image: AssetImage(
                      'assets/images/default_profile.png',
                    ), // Fallback if no user
                    fit: BoxFit.cover,
                  ),
                  color: Colors.grey[300],
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 40),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  width: ResponsiveHelper.scaleV(context, 24),
                  height: ResponsiveHelper.scaleV(context, 24),
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      width: 2,
                    ),
                  ),
                  child: const Center(
                    child: Icon(Icons.add, color: Colors.white, size: 16),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: ResponsiveHelper.scaleV(context, 5)),
          Text(
            'Your story',
            style: TextStyle(fontSize: ResponsiveHelper.scaleV(context, 12)),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _StoryItem extends StatelessWidget {
  final User user;

  const _StoryItem({required this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: ResponsiveHelper.symetric(context, h: 8.0, v: 8.0),
      child: Column(
        children: [
          Container(
            padding: ResponsiveHelper.all(context, 2.5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient:
                  user.hasStory
                      ? const LinearGradient(
                        colors: [
                          Color(0xFFFEDA75),
                          Color(0xFFFA7E1E),
                          Color(0xFFD62976),
                          Color(0xFF962FBF),
                          Color(0xFF4F5BD5),
                        ],
                        begin: Alignment.bottomLeft,
                        end: Alignment.topRight,
                      )
                      : null,
              border:
                  user.hasStory
                      ? null
                      : Border.all(color: Colors.grey[300]!, width: 1),
            ),
            child: Container(
              padding: ResponsiveHelper.all(context, 2), // White gap
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).scaffoldBackgroundColor,
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: user.profileImageUrl,
                  width: ResponsiveHelper.scaleV(context, 60),
                  height: ResponsiveHelper.scaleV(context, 60),
                  fit: BoxFit.cover,
                  placeholder:
                      (context, url) => Container(color: Colors.grey[300]),
                  errorWidget: (context, url, error) => const Icon(Icons.error),
                ),
              ),
            ),
          ),
          SizedBox(height: ResponsiveHelper.scaleV(context, 5)),
          SizedBox(
            width: ResponsiveHelper.scaleV(context, 70),
            child: Text(
              user.username,
              style: TextStyle(fontSize: ResponsiveHelper.scaleV(context, 12)),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}
