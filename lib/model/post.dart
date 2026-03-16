
// lib/models/post.dart
import 'package:instagram/model/user.dart';

class Post {
  final String id;
  final User user;
  final List<String> imageUrls;
  final String caption;
  final int likes;
  final DateTime timestamp;
  final bool isLiked;
  final bool isSaved;
  final List<Comment>? comments;

  Post({
    required this.id,
    required this.user,
    required this.imageUrls,
    required this.caption,
    required this.likes,
    required this.timestamp,
    this.isLiked = false,
    this.isSaved = false,
    this.comments,
  });

  Post copyWith({
    bool? isLiked,
    bool? isSaved,
    int? likes,
  }) {
    return Post(
      id: id,
      user: user,
      imageUrls: imageUrls,
      caption: caption,
      likes: likes ?? this.likes,
      timestamp: timestamp,
      isLiked: isLiked ?? this.isLiked,
      isSaved: isSaved ?? this.isSaved,
      comments: comments,
    );
  }
}

class Comment {
  final User user;
  final String text;
  final DateTime timestamp;

  Comment({
    required this.user,
    required this.text,
    required this.timestamp,
  });
}