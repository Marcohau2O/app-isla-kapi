import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/gradient_background.dart';
import '../../../core/constants/colors.dart';

class CharacterDetailAlliance extends StatefulWidget {
  const CharacterDetailAlliance({super.key});

  @override
  State<CharacterDetailAlliance> createState() => _CharacterDetailAlliance();
}


class _CharacterDetailAlliance extends State<CharacterDetailAlliance> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _storyPages = [
    { "name": "Kapi", "image": "assets/images/character/kapi-load.png", "description": "Kapi es un explorador valiente, curioso y rápido. Siempre encuentra una solución.", }, 
    { "name": "Abuela Kapi", "image": "assets/images/character/abuela-kapi.png", "description": "La abuela de Kapi, llena de sabiduría y consejos. Guardiana de historias antiguas.", },
  ];

    @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Aliados"),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          onPressed: () => context.go('/home'),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: GradientBackground(
        child: Column(
          children: [
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _storyPages.length,
                onPageChanged: (index) => setState(() => _currentPage = index),
                itemBuilder: (context, index) {
                  final page = _storyPages[index];
                  return AnimatedSwitcher(
                    duration: const Duration(milliseconds: 600),
                    child: Padding(
                      key: ValueKey(index),
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (page["image"] != null)
                            Image.asset(
                              page["image"]!,
                              height: 220,
                              fit: BoxFit.contain,
                            ),
                          const SizedBox(height: 30),
                          Text(
                            page["name"]!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.yellow,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              shadows: [
                                Shadow(color: Colors.black54, blurRadius: 4)
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            page["description"]!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 18,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            // 🔹 Indicadores animados
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                _storyPages.length,
                (index) => AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.symmetric(horizontal: 5),
                  width: _currentPage == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: _currentPage == index
                        ? AppColors.coral
                        : Colors.white30,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.only(bottom: 32.0),
              child: ElevatedButton(
                onPressed: () {
                  if (_currentPage < _storyPages.length - 1) {
                    _pageController.nextPage(
                      duration: const Duration(milliseconds: 400),
                      curve: Curves.easeInOut,
                    );
                  } else {
                    context.go('/home');
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.coral,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  _currentPage < _storyPages.length - 1
                      ? "Siguiente"
                      : "Comenzar Aventura 🚀",
                  style: const TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}