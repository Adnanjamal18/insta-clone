import 'package:instaclone/models/user.dart';

class Post {
  final String id;
  final User user;
  final List<String> imageUrls;
  final int likesCount;
  final String caption;
  final DateTime timestamp;
  bool isLiked;
  bool isSaved;

  Post({
    required this.id,
    required this.user,
    required this.imageUrls,
    required this.likesCount,
    required this.caption,
    required this.timestamp,
    this.isLiked = false,
    this.isSaved = false,
  });

  // Helper method to toggle like status
  void toggleLike() {
    isLiked = !isLiked;
  }

  // Helper method to toggle save status
  void toggleSave() {
    isSaved = !isSaved;
  }
}
