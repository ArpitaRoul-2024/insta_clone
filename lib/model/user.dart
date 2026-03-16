// lib/models/user.dart
class User {
  final String id;
  final String username;
  final String profileImageUrl;
  final bool isVerified;

  User({
    required this.id,
    required this.username,
    required this.profileImageUrl,
    this.isVerified = false,
  });
}


