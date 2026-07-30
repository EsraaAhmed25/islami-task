import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_style.dart';
import 'package:app_islami/providers/mst_recent_provider.dart';
import 'package:app_islami/screens/detils/sura_details_screen.dart';
import 'package:app_islami/screens/detils/sura_details_screen1.dart';
import 'package:app_islami/screens/home_screen.dart';
import 'package:app_islami/screens/OnBoardingScreen.dart';
import 'package:app_islami/screens/splash_screen1.dart';
import 'package:app_islami/screens/splash_screen2.dart';

import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';

import 'core/App_route.dart';
import 'core/App_them.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => MstRecentProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoute.SplashScreen,
      theme: AppThem.darkthem,
      darkTheme: AppThem.darkthem,
      themeMode: ThemeMode.dark,
      routes: {
        AppRoute.homeRouteName: (context) => HomeScreen(),
        AppRoute.SuraDetailsScreenRouteName: (context) => SuraDetailsScreen(),
        AppRoute.SuraDetailsScreen1RouteName: (context) => SuraDetailsScreen1(),
        AppRoute.OnBoardingScreen: (context) => OnBoardingScreen(),
        AppRoute.SplashScreen: (context) => SplashScreen(),
        AppRoute.SplashScreen2: (context) => SplashScreen2(),
        //AppRoute.sebhaScreen:(context) => ,
      },
    );
  }
}
