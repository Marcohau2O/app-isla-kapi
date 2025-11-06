import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const _AnimatedSky(),
        Positioned.fill(child: SafeArea(child: child))
      ],
    );
  }
}

class _AnimatedSky extends StatelessWidget {
  const _AnimatedSky();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0B3954), Color(0xFF087E8B)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter
            ),
          ),
        ),
        const Positioned(
          top: 60,
          left: -80,
          child: CloudWidget(width: 250, opacity: 0.6, animationDuration: 30),
        ),
        const Positioned(
          top: 150,
          right: -100,
          child: CloudWidget(width: 300, opacity: 0.5, animationDuration: 40,)
        ),
        const Positioned(
          top: 300,
          left: -120,
          child: CloudWidget(width: 340, opacity: 0.4, animationDuration: 35,),
        )
      ],
    );
  }
}

class CloudWidget extends StatelessWidget {
  final double width;
  final double opacity;
  final int animationDuration;

  const CloudWidget({
    super.key,
    required this.width,
    this.opacity = 0.5,
    this.animationDuration = 30,
  });

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/cloud.png',
      width: width,
      color: Colors.white.withOpacity(opacity),
    )
        .animate(
          onPlay: (controller) => controller.repeat(period: Duration(seconds: animationDuration * 2)),
        )
        .moveX(
          begin: -15,
          end: 15,
          duration: Duration(seconds: animationDuration),
          curve: Curves.easeInOut,
        );
  }
}
