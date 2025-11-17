import 'package:app_isla_kappi/data/services/community_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/post_model.dart';

class PostCard extends StatefulWidget {
  final Post post;
  final VoidCallback? onComment;
  final VoidCallback? onTap;
  final VoidCallback? onLike;

  const PostCard({
    super.key,
    required this.post,
    this.onComment,
    this.onTap,
    this.onLike,
  });

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool _isLiking = false;
  bool hasLiked = false;

  @override
  void initState() {
    super.initState();
    hasLiked = widget.post.liked;
  }

  Future<void> _handleLike() async {
  if (_isLiking) return;

  setState(() => _isLiking = true);

  final result = await CommunityService.likePost(widget.post.id);

  if (result != null) {
    setState(() {
      widget.post.likes = result["likes"];
      hasLiked = result["liked"];
    });
  }

  setState(() => _isLiking = false);
}


  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: widget.onTap,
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
              /// ✅ Autor
              Text(
                widget.post.author,
                style: GoogleFonts.carterOne(
                  color: AppColors.yellow,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                widget.post.content,
                style: const TextStyle(color: Colors.white),
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.thumb_up_alt, color: hasLiked ? Colors.blueAccent : Colors.white54),
                        onPressed: _isLiking ? null : _handleLike,
                      ),
                      Text(
                        "${widget.post.likes}",
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                  Text(
                    "${widget.post.createdAt.toLocal()}".split(' ')[0],
                    style: const TextStyle(color: Colors.white38, fontSize: 12),
                  ),
                  IconButton(
                    icon: const Icon(Icons.comment, color: Colors.white70),
                    onPressed: widget.onComment,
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
