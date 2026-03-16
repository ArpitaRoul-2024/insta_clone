// lib/models/story.dart
import 'package:instagram/model/user.dart';

class Story {
  final String id;
  final User user;
  final bool isViewed;
  final bool isLive;

  Story({
    required this.id,
    required this.user,
    this.isViewed = false,
    this.isLive = false,
  });
}