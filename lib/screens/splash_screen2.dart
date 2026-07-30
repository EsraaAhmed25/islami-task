import 'package:app_islami/core/App_route.dart';
import 'package:flutter/material.dart';

import '../core/App_image.dart';
import 'OnBoardingScreen.dart';

class SplashScreen2 extends StatefulWidget {
  static const String routeName = 'splash';

  const SplashScreen2({super.key});

  @override
  State<SplashScreen2> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen2> {
  @override
  void initState() {
    super.initState();

    // الانتظار لمدة 3 ثوانٍ ثم الانتقال للشاشة التالية
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacementNamed(context, AppRoute.OnBoardingScreen);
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
            image: AssetImage(AppImage.SplashScreen2),
            fit: BoxFit.cover, // ملء الشاشة بالكامل
          ),
        ),
      ),
    );
  }
}
