// lib/widgets/feed/post_actions.dart
import 'package:flutter/material.dart';

class PostActions extends StatelessWidget {
  final bool isLiked;
  final bool isSaved;
  final VoidCallback onLike;
  final VoidCallback onSave;
  final VoidCallback onComment;
  final VoidCallback onShare;

  const PostActions({
    super.key,
    required this.isLiked,
    required this.isSaved,
    required this.onLike,
    required this.onSave,
    required this.onComment,
    required this.onShare,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Like button
        GestureDetector(
          onTap: onLike,
          child: Icon(
            isLiked ? Icons.favorite : Icons.favorite_border,
            color: isLiked ? Colors.red : Colors.black,
            size: 26,
          ),
        ),
        const SizedBox(width: 16),

        GestureDetector(
          onTap: onComment,
          child: Image.asset(
            'assets/chat.png',
            width: 22,
            height: 22,
          ),
        ),
        const SizedBox(width: 16),

        GestureDetector(
          onTap: onShare,
          child: Image.asset(
            'assets/repost.png',
            width: 24,
            height: 24,
          ),
        ),             const SizedBox(width: 16),
        GestureDetector(
          onTap: onComment,
          child: Image.asset(
            'assets/send.png',
            width: 24,
            height: 24,
          ),
        ),

        const Spacer(),

        // Save button
        GestureDetector(
          onTap: onSave,
          child: Icon(
            isSaved ? Icons.bookmark : Icons.bookmark_border,
            size: 26,
          ),
        ),
      ],
    );
  }
}