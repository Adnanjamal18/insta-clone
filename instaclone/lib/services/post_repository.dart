import 'dart:math';
import 'package:instaclone/models/post.dart';
import 'package:instaclone/models/user.dart';

class PostRepository {
  final Random _random = Random();

  // Realistic mock data using high-quality image placeholders
  final List<String> _profileImages = [
    'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=150&q=80',
    'https://images.unsplash.com/photo-1517841905240-472988babdf9?auto=format&fit=crop&w=150&q=80',
  ];

  final List<String> _postImages = [
    'https://images.unsplash.com/photo-1682687220742-aba13b6e50ba?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1682687982501-1e58f8111221?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1682687220063-4742bd7fd538?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1682695794816-7b0649afc2b9?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1682685797769-481b48222adf?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1472214103451-9374bd1c798e?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1501854140801-50d01698950b?auto=format&fit=crop&w=800&q=80',
    'https://images.unsplash.com/photo-1469474968028-56623f02e42e?auto=format&fit=crop&w=800&q=80',
  ];

  final List<String> _usernames = [
    'travel_diaries',
    'nature.lover',
    'photo_graphy',
    'wanderlust_soul',
    'explore_world',
  ];

  final List<String> _captions = [
    'Lost in the beauty of nature. 🌲',
    'Sunset vibes and chill times. 🌅',
    'Can\'t get enough of this view! 😍',
    'Exploring the unknown. 🗺️',
    'A quick getaway for the weekend.',
    'Finding peace in the mountains. ⛰️',
    'Golden hour magic ✨',
    'Wandering where the WiFi is weak.',
  ];

  Future<List<Post>> fetchPosts({int page = 0, int limit = 10}) async {
    // Simulate network latency of 1.5 seconds
    await Future.delayed(const Duration(milliseconds: 1500));

    return List.generate(limit, (index) {
      final isCarousel = _random.nextBool(); // 50% chance of being a carousel
      final imagesCount =
          isCarousel ? _random.nextInt(3) + 2 : 1; // 2 to 4 images if carousel
      final images = List.generate(
        imagesCount,
        (_) => _postImages[_random.nextInt(_postImages.length)],
      );

      final postIndex = (page * limit) + index;
      final userIndex = _random.nextInt(_usernames.length);

      return Post(
        id: 'post_$postIndex',
        user: User(
          id: 'user_$userIndex',
          username: _usernames[userIndex],
          profileImageUrl: _profileImages[userIndex],
          hasStory: _random.nextBool(),
        ),
        imageUrls: images,
        likesCount: _random.nextInt(5000) + 10,
        caption: _captions[_random.nextInt(_captions.length)],
        timestamp: DateTime.now().subtract(
          Duration(hours: _random.nextInt(48)),
        ),
        isLiked: false,
        isSaved: false,
      );
    });
  }

  // Returns mock users for the stories tray
  Future<List<User>> fetchStories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.generate(10, (index) {
      final userIndex = index % _usernames.length;
      return User(
        id: 'story_user_$index',
        username: _usernames[userIndex],
        profileImageUrl: _profileImages[userIndex],
        hasStory: true,
      );
    });
  }
}
