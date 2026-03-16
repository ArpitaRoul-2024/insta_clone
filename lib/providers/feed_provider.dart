// lib/providers/feed_provider.dart (Updated)
import 'package:flutter/material.dart';

import '../model/post.dart';
import '../model/story.dart';
import '../model/user.dart';
import '../repositaries/post_repositary.dart';


class FeedProvider with ChangeNotifier {
  final PostRepository _repository = PostRepository();

  List<Story> _stories = [];
  String? _error;

  // Getters
  List<Story> get stories => _stories;
  String? get error => _error;

  // Toggle states
  final Map<String, bool> _likedPosts = {};
  final Map<String, bool> _savedPosts = {};

  FeedProvider() {
    _stories = _repository.getStories();
  }

  bool isPostLiked(String postId) => _likedPosts[postId] ?? false;
  bool isPostSaved(String postId) => _savedPosts[postId] ?? false;

  Future<List<Post>> loadMorePosts({required int pageKey}) async {
    try {
      final newPosts = await _repository.fetchPosts(page: pageKey);

      // Track like/save states for new posts
      for (var post in newPosts) {
        _likedPosts.putIfAbsent(post.id, () => post.isLiked);
        _savedPosts.putIfAbsent(post.id, () => post.isSaved);
      }

      _error = null;
      notifyListeners();

      return newPosts;
    } catch (e) {
      _error = e.toString();
      notifyListeners();
      rethrow;
    }
  }

  void toggleLike(String postId) {
    _likedPosts[postId] = !(_likedPosts[postId] ?? false);
    notifyListeners();
  }

  void toggleSave(String postId) {
    _savedPosts[postId] = !(_savedPosts[postId] ?? false);
    notifyListeners();
  }

  Future<void> refreshFeed() async {
    _likedPosts.clear();
    _savedPosts.clear();
    _error = null;
    notifyListeners();
  }
}