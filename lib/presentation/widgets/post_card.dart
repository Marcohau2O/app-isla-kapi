import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/post_model.dart';

class PostCard extends StatelessWidget {
  final Post post;
  final VoidCallback? onComment;
  final VoidCallback? onTap;

  const PostCard({
    super.key,
    required this.post,
    this.onComment,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap, // 👈 habilita la navegación al tocar la card
      borderRadius: BorderRadius.circular(16),
      splashColor: AppColors.coral.withOpacity(0.3),
      child: Card(
        color: AppColors.turquoise.withOpacity(0.3),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                post.author,
                style: GoogleFonts.carterOne(
                  color: AppColors.yellow,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                post.content,
                style: const TextStyle(color: Colors.white),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "${post.likes} ❤️",
                    style: const TextStyle(color: Colors.white70),
                  ),
                  Text(
                    "${post.createdAt.toLocal()}".split(' ')[0],
                    style: const TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                  IconButton(
                    icon: const Icon(Icons.comment, color: Colors.white70),
                    onPressed: onComment,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
