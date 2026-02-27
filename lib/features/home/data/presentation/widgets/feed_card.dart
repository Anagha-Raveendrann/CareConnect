import 'package:care_connect/features/home/data/models/feed_model.dart';
import 'package:flutter/material.dart';


class PostCard extends StatelessWidget {
  final FeedModel post;
  final VoidCallback? onPlayTap;

  const PostCard({
    super.key,
    required this.post,
    this.onPlayTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Profile Row
        Row(
          children: [
            CircleAvatar(
              radius: 18,
              backgroundImage: AssetImage(post.profileImage),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  post.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  post.time,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            )
          ],
        ),

        const SizedBox(height: 12),

        /// Image with Play Button
        Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                post.postImage,
                height: 300,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            GestureDetector(
              onTap: onPlayTap,
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.play_arrow, size: 35),
              ),
            )
          ],
        ),

        const SizedBox(height: 10),

        Text(
          post.description,
          style: const TextStyle(color: Colors.grey),
        ),

        const SizedBox(height: 20),
      ],
    );
  }
}