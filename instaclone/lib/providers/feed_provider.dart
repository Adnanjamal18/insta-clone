import 'package:flutter/foundation.dart';
import 'package:instaclone/models/post.dart';
import 'package:instaclone/models/user.dart';
import 'package:instaclone/services/post_repository.dart';

class FeedProvider with ChangeNotifier {
  final PostRepository _repository = PostRepository();

  List<Post> _posts = [];
  List<User> _stories = [];

  bool _isLoading = true;
  bool _isPaginating = false;
  int _currentPage = 0;
  final int _limit = 10;

  List<Post> get posts => _posts;
  List<User> get stories => _stories;
  bool get isLoading => _isLoading;
  bool get isPaginating => _isPaginating;

  FeedProvider() {
    _initFeed();
  }

  Future<void> _initFeed() async {
    _isLoading = true;
    notifyListeners();

    try {
      final fetchedPosts = await _repository.fetchPosts(
        page: _currentPage,
        limit: _limit,
      );
      final fetchedStories = await _repository.fetchStories();

      _posts = fetchedPosts;
      _stories = fetchedStories;
    } catch (e) {
      debugPrint('Error fetching feed: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMorePosts() async {
    if (_isPaginating || _isLoading) return;

    _isPaginating = true;
    notifyListeners();

    try {
      _currentPage++;
      final newPosts = await _repository.fetchPosts(
        page: _currentPage,
        limit: _limit,
      );
      _posts.addAll(newPosts);
    } catch (e) {
      debugPrint('Error paginating posts: $e');
      _currentPage--; // Revert page count on error
    } finally {
      _isPaginating = false;
      notifyListeners();
    }
  }

  void toggleLike(String postId) {
    final index = _posts.indexWhere((post) => post.id == postId);
    if (index != -1) {
      _posts[index].toggleLike();
      notifyListeners();
    }
  }

  void toggleSave(String postId) {
    final index = _posts.indexWhere((post) => post.id == postId);
    if (index != -1) {
      _posts[index].toggleSave();
      notifyListeners();
    }
  }
}
