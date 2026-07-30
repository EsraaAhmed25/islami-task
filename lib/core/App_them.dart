import 'package:flutter/material.dart';

import 'App_color.dart';
import 'App_style.dart';

class AppThem {
  static ThemeData darkthem = ThemeData(
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      selectedItemColor: colorApp.whitecolor,
      unselectedItemColor: colorApp.blackcolor,
      selectedLabelStyle: AppStyle.bold12white,
    ),
    textTheme: TextTheme(headlineLarge: AppStyle.bold16white),
  );

  static ThemeData lightthem = ThemeData(
    textTheme: TextTheme(
      headlineLarge: AppStyle.bold16white.copyWith(color: Colors.amber),
    ),
  );
}
