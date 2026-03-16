// lib/repositories/post_repository.dart (Complete Version)
import 'dart:async';
import 'dart:math';

import '../model/post.dart';
import '../model/story.dart';
import '../model/user.dart';


class PostRepository {
  static const int _pageSize = 10;
  static const Duration _simulatedDelay = Duration(milliseconds: 1500);

  final List<User> _mockUsers = [
    User(
      id: '1',
      username: 'johndoe',
      profileImageUrl: 'https://picsum.photos/200/200?random=1',
      isVerified: true,
    ),
    User(
      id: '2',
      username: 'janesmith',
      profileImageUrl: 'https://picsum.photos/200/200?random=2',
    ),
    User(
      id: '3',
      username: 'travel_photography',
      profileImageUrl: 'https://picsum.photos/200/200?random=3',
      isVerified: true,
    ),
    User(
      id: '4',
      username: 'foodie_adventures',
      profileImageUrl: 'https://picsum.photos/200/200?random=4',
    ),
    User(
      id: '5',
      username: 'fitness_guru',
      profileImageUrl: 'https://picsum.photos/200/200?random=5',
    ),
    User(
      id: '6',
      username: 'tech_reviews',
      profileImageUrl: 'https://picsum.photos/200/200?random=6',
      isVerified: true,
    ),
    User(
      id: '7',
      username: 'art_daily',
      profileImageUrl: 'https://picsum.photos/200/200?random=7',
    ),
    User(
      id: '8',
      username: 'music_lover',
      profileImageUrl: 'https://picsum.photos/200/200?random=8',
    ),
  ];

  List<String> _getRandomImages() {
    final random = Random();
    final count = random.nextInt(3) + 1; // 1-3 images per post

    return List.generate(count, (index) {
      return 'https://picsum.photos/400/400?random=${random.nextInt(1000)}';
    });
  }

  String _getRandomCaption() {
    final captions = [
      'Beautiful day! ☀️ #blessed',
      'Living my best life ✨ #goodvibes',
      'Weekend vibes 🎉 #weekend',
      'New adventure begins 🌍 #travel',
      'Simple pleasures 🍃 #nature',
      'Making memories 📸 #photography',
      'Good times + crazy friends 🤍 #friends',
      'Sunset chaser 🌅 #sunset',
      'Coffee and contemplation ☕️ #coffee',
      'Nature is healing 🌿 #naturelover',
      'City lights 🌃 #citylife',
      'Work hard, play harder 💪 #motivation',
      'Foodie paradise 🍜 #food',
      'Fitness journey 🏋️‍♂️ #fitness',
      'Creative process 🎨 #art',
    ];
    return captions[Random().nextInt(captions.length)];
  }

  Future<List<Post>> fetchPosts({required int page}) async {
    // Simulate network delay
    await Future.delayed(_simulatedDelay);

    // Simulate random errors (10% chance) - only for non-first pages to avoid frustrating initial load
    if (page > 0 && Random().nextDouble() < 0.1) {
      throw Exception('Network error. Please check your connection.');
    }

    final startIndex = page * _pageSize;

    return List.generate(_pageSize, (index) {
      final user = _mockUsers[Random().nextInt(_mockUsers.length)];
      final images = _getRandomImages();
      final random = Random();

      return Post(
        id: 'post_${startIndex + index}_${DateTime.now().millisecondsSinceEpoch}',
        user: user,
        imageUrls: images,
        caption: _getRandomCaption(),
        likes: random.nextInt(5000) + 100,
        timestamp: DateTime.now().subtract(
          Duration(minutes: random.nextInt(1440) + (page * 100)), // Older posts for later pages
        ),
        isLiked: false, // Start with false, we'll manage state in provider
        isSaved: false,
        comments: List.generate(random.nextInt(20), (i) => Comment(
          user: _mockUsers[random.nextInt(_mockUsers.length)],
          text: 'Great post! 🔥',
          timestamp: DateTime.now().subtract(Duration(hours: random.nextInt(24))),
        )),
      );
    });
  }

  List<Story> getStories() {
    final random = Random();
    // Add current user's story first (like Instagram)
    final allUsers = [
      User(
        id: 'current_user',
        username: 'Your Story',
        profileImageUrl: 'https://picsum.photos/200/200?random=999',
      ),
      ..._mockUsers,
    ];

    return allUsers.map((user) => Story(
      id: 'story_${user.id}',
      user: user,
      isViewed: user.id != 'current_user' ? random.nextBool() : false,
      isLive: random.nextBool() && random.nextBool(), // 25% chance of live
    )).toList();
  }
}