import 'package:app_isla_kappi/presentation/widgets/alert.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/colors.dart';
import '../../data/services/community_service.dart';

class CreatePostModal extends StatefulWidget {
  final VoidCallback onPostCreated;
  const CreatePostModal({super.key, required this.onPostCreated});

  @override
  State<CreatePostModal> createState() => _CreatePostModalState();
}

class _CreatePostModalState extends State<CreatePostModal> {
  final TextEditingController _controller = TextEditingController();
  bool _isPosting = false;

  Future<void> _submitPost() async {
    if (_controller.text.trim().isEmpty) return;
    setState(() => _isPosting = true);

    final success = await CommunityService.createPost(_controller.text.trim());

    setState(() => _isPosting = false);
    if (success) {
      widget.onPostCreated();
      Navigator.pop(context);
      showAppAlert(context, "Publicación creada 🌴", color: Colors.green);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 24,
        left: 16,
        right: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.deepBlue,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Crear publicación",
            style: GoogleFonts.carterOne(
              color: AppColors.yellow,
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _controller,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: "¿Qué quieres compartir hoy?",
              filled: true,
              fillColor: AppColors.turquoise.withOpacity(0.3),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
              hintStyle: const TextStyle(color: Colors.white70),
            ),
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _isPosting ? null : _submitPost,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.coral,
              padding:
                  const EdgeInsets.symmetric(horizontal: 60, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: _isPosting
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text("Publicar",style: TextStyle(color: Colors.white),
                ),
          ),
        ],
      ),
    );
  }
}
