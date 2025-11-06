import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
// import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      context.go('/login');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // child: Lottie.asset(
        //   'assets/animations/island.json',
        //   width: 250,
        //   height: 250,
        //   fit: BoxFit.contain,
        // ),
      ),
    );
  }
}
