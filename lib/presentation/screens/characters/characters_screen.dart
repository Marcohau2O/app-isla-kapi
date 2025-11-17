import 'package:flutter/material.dart';
import '../../../core/constants/colors.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/gradient_background.dart';

class CharactersScreen extends StatefulWidget {
  const CharactersScreen({super.key});

  @override
  State<CharactersScreen> createState() => _CharactersScreenState();
}

class _CharactersScreenState extends State<CharactersScreen> {
  final List<Map<String, String>> _tabs = [
    {'label': 'Alianza', 'path': '/character_A'},
    {'label': 'Enemigo', 'path': '/character_B'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Personajes - La Isla de Kapi"),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30,),
          onPressed: () => context.go('/home'),
        ),
      ),
      body: GradientBackground(
        child: Center(
          child: Column(
          mainAxisSize: MainAxisSize.min,
          children: _tabs.map((tab) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 12.0),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.beige,
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () => context.go(tab['path']!),
                child: Text(
                  tab['label']!,
                  style: const TextStyle(fontSize: 20),
                ),
              ),
            );
          }).toList(),
          ),
        ),
      ),
    );
  }
}
