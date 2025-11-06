import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/colors.dart';
import '../../widgets/gradient_background.dart';
import '../../../data/models/post_model.dart';
import '../../../data/services/community_service.dart';
import '../../widgets/post_card.dart';
import '../../widgets/create_post_modal.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  late Future<List<Post>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _postsFuture = CommunityService.getPosts();
  }

  void _refreshPosts() {
    setState(() {
      _postsFuture = CommunityService.getPosts();
    });
  }

  void _openCreatePost() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => CreatePostModal(onPostCreated: _refreshPosts),
    );
  }

  // void _openCommentModal(Post post) {
  //   final TextEditingController _controller = TextEditingController();
  //   bool _isCommenting = false;

  //   showModalBottomSheet(
  //     context: context,
  //     isScrollControlled: true,
  //     backgroundColor: Colors.transparent,
  //     builder: (context) {
  //       return StatefulBuilder(
  //         builder: (context, setState) {
  //           return Container(
  //             padding: EdgeInsets.only(
  //               top: 24,
  //               left: 16,
  //               right: 16,
  //               bottom: MediaQuery.of(context).viewInsets.bottom + 20,
  //             ),
  //             decoration: BoxDecoration(
  //               color: AppColors.deepBlue,
  //               borderRadius:
  //                   const BorderRadius.vertical(top: Radius.circular(24)),
  //             ),
  //             child: Column(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 Text(
  //                   "Agregar comentario",
  //                   style: GoogleFonts.carterOne(
  //                     color: AppColors.yellow,
  //                     fontSize: 20,
  //                   ),
  //                 ),
  //                 const SizedBox(height: 20),
  //                 TextField(
  //                   controller: _controller,
  //                   maxLines: 3,
  //                   decoration: InputDecoration(
  //                     hintText: "¿Qué piensas sobre esta publicación?",
  //                     filled: true,
  //                     fillColor: AppColors.turquoise.withOpacity(0.3),
  //                     border: OutlineInputBorder(
  //                       borderRadius: BorderRadius.circular(16),
  //                       borderSide: BorderSide.none,
  //                     ),
  //                     hintStyle: const TextStyle(color: Colors.white70),
  //                   ),
  //                   style: const TextStyle(color: Colors.white),
  //                 ),
  //                 const SizedBox(height: 20),
  //                 ElevatedButton(
  //                   onPressed: _isCommenting
  //                       ? null
  //                       : () async {
  //                           if (_controller.text.trim().isEmpty) return;

  //                           setState(() => _isCommenting = true);

  //                           final success = await CommunityService.commentPost(
  //                             post.id,
  //                             _controller.text.trim(),
  //                           );

  //                           setState(() => _isCommenting = false);

  //                           if (success && context.mounted) {
  //                             Navigator.pop(context);
  //                             _refreshPosts();
  //                           }
  //                         },
  //                   style: ElevatedButton.styleFrom(
  //                     backgroundColor: AppColors.coral,
  //                     padding: const EdgeInsets.symmetric(
  //                         horizontal: 60, vertical: 14),
  //                     shape: RoundedRectangleBorder(
  //                       borderRadius: BorderRadius.circular(20),
  //                     ),
  //                   ),
  //                   child: _isCommenting
  //                       ? const CircularProgressIndicator(color: Colors.white)
  //                       : const Text("Comentar"),
  //                 ),
  //               ],
  //             ),
  //           );
  //         },
  //       );
  //     },
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Historia"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: GradientBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  "🌴 Comunidad Kapi",
                  style: GoogleFonts.carterOne(
                    color: AppColors.yellow,
                    fontSize: 26,
                  ),
                ),
              ),
              Expanded(
                child: FutureBuilder<List<Post>>(
                  future: _postsFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Center(
                        child: Text(
                          'Error al cargar publicaciones',
                          style: TextStyle(color: AppColors.yellow),
                        ),
                      );
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: Text(
                          'No hay publicaciones todavia 🏝️',
                          style: TextStyle(color: AppColors.yellow),
                        ),
                      );
                    }

                    final posts = snapshot.data!;
                    return ListView.builder(
                      itemCount: posts.length,
                      itemBuilder: (context, index) {
                        final post = posts[index];
                        return PostCard(
                          post: post,
                          onTap: () => context.push('/post/${post.id}', extra: post),
                          // onComment: () => _openCommentModal(post), // Pasar callback
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.coral,
        onPressed: _openCreatePost,
        child: const Icon(Icons.add),
      ),
    );
  }
}
