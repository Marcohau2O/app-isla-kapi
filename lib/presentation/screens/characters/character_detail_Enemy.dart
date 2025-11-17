import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/colors.dart';
import '../../widgets/gradient_background.dart';

class CharacterDetailEnemy extends StatefulWidget {
  const CharacterDetailEnemy({super.key});
  
  @override
  State<CharacterDetailEnemy> createState() => _CharacterDetailEnemy();
  }

 class _CharacterDetailEnemy extends State<CharacterDetailEnemy> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _storyPages = [
    {
      "name": "Dado Malo",
      "image": "assets/images/character/Enemigo1.png",
      "description":
          "Un dado poseído por la mala fortuna. Siempre aparece para torcer el destino de todos.",
    },
    {
      "name": "Bola 8",
      "image": "assets/images/character/Enemigo2.png",
      "description":
          "Una esfera oscura llena de misterio. Sus decisiones impredecibles siempre traen problemas.",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Enemigos"),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 30,
          ),
          onPressed: () => context.go('/characters'),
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
                onPageChanged: (index) =>
                    setState(() => _currentPage = index),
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
                                Shadow(
                                    color: Colors.black54,
                                    blurRadius: 4),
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

            // Indicadores animados (puedes quitarlos si no los quieres)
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
          ],
        ),
      ),
    );
  }
 }