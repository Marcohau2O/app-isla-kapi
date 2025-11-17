import 'package:app_isla_kappi/data/local/token_storage.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/colors.dart';
import '../../widgets/gradient_background.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> _tabs = [
    {'label': 'Historia', 'path': '/story', 'icon': '📜'},
    {'label': 'Personajes', 'path': '/characters', 'icon': '🧙'},
    {'label': 'Comunidad', 'path': '/community', 'icon': '💬'},
    // {'label': 'Recompensas', 'path': '/rewards', 'icon': '🎁'},
    {'label': 'Perfil', 'path': '/profile', 'icon': '📜'},
  ];

  Future<void> _logout() async {
    await TokenStorage.clearToken();
    if (mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("La Isla de Kapi"),
        centerTitle: true,
        actions: [
          IconButton(
            color: Colors.redAccent,
            icon: const Icon(Icons.logout, size: 33,),
            onPressed: _logout,
            tooltip: "Cerrar sesión",
          )
        ],
      ),
      body: GradientBackground(
        child: Center(
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
            children: _tabs.map((tab) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 15.0),
                child: ElevatedButton.icon(
                  icon: Text(tab['icon']!, style: const TextStyle(fontSize: 24)),
                  label: Text(
                    tab['label']!,
                    style: const TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.beige,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 4,
                  ),
                  onPressed: () => context.go(tab['path']!),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
