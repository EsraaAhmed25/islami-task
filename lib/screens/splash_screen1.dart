import 'package:app_islami/core/App_route.dart';
import 'package:flutter/material.dart';

import '../core/App_image.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        // استخدمي pushReplacementNamed لمنع المستخدم من الرجوع لـ Splash عند ضغط Back
        Navigator.pushReplacementNamed(context, AppRoute.SplashScreen2);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImage.SplashScreen),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
