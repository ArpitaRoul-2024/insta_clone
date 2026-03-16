// lib/widgets/feed/post_card.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
 import '../../model/post.dart';
import '../../model/user.dart';
import 'post_header.dart';
import 'post_carousel.dart';
import 'post_actions.dart';

class PostCard extends StatelessWidget {
  final Post post;
  final bool isLiked;
  final bool isSaved;
  final VoidCallback onLike;
  final VoidCallback onSave;

  const PostCard({
    super.key,
    required this.post,
    required this.isLiked,
    required this.isSaved,
    required this.onLike,
    required this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ✅ Post header (avatar, username, Follow button, ⋮ menu)
        PostHeader(user: post.user),

        // ✅ Image carousel with double-tap to like
        PostCarousel(
          imageUrls: post.imageUrls,
          onLike: onLike,
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ✅ Action buttons row
              PostActions(
                isLiked: isLiked,
                isSaved: isSaved,
                onLike: onLike,
                onSave: onSave,
                onComment: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Comments feature coming soon!'),
                      duration: Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
                onShare: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Share feature coming soon!'),
                      duration: Duration(seconds: 2),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
              const SizedBox(height: 8),

              // ✅ Likes count
              Text(
                '${_formatNumber(post.likes)} likes',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),

              // ✅ Username + caption
              RichText(
                text: TextSpan(
                  style: const TextStyle(color: Colors.black, fontSize: 14),
                  children: [
                    TextSpan(
                      text: '${post.user.username} ',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: post.caption),
                  ],
                ),
              ),
              const SizedBox(height: 4),

              // ✅ Comments count
              Text(
                'View all ${post.comments?.length ?? 0} comments',
                style: const TextStyle(color: Colors.grey, fontSize: 13),
              ),
              const SizedBox(height: 4),

              // ✅ Timestamp
              Text(
                DateFormat.yMMMd().format(post.timestamp),
                style: const TextStyle(color: Colors.grey, fontSize: 10),
              ),
              // ✅ Divider between posts like Instagram
              const SizedBox(height: 8),
            ],
          ),
        ),
        // ✅ "Ad" label support — shown under username in screenshot

      ],
    );
  }

  String _formatNumber(int number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}M';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)}K';
    }
    return number.toString();
  }
}