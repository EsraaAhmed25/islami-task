import 'dart:ui';
import 'package:flutter/src/painting/text_style.dart';
import 'package:google_fonts/google_fonts.dart';

import 'App_color.dart' show colorApp;

class AppStyle {
  static TextStyle bold16white = GoogleFonts.elMessiri(
    fontSize: 16,
    color: colorApp.whitecolor,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold16black = GoogleFonts.elMessiri(
    fontSize: 16,
    color: colorApp.blackcolor,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold12white = GoogleFonts.elMessiri(
    fontSize: 12,
    color: colorApp.whitecolor,
    fontWeight: FontWeight.bold,
  );

  static TextStyle bold24black = GoogleFonts.elMessiri(
    fontSize: 24,
    color: colorApp.blackcolor,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold24glob = GoogleFonts.elMessiri(
    fontSize: 24,
    color: colorApp.globcolor,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold20glob = GoogleFonts.elMessiri(
    fontSize: 20,
    color: colorApp.globcolor,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold14black = GoogleFonts.elMessiri(
    fontSize: 14,
    color: colorApp.blackcolor,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold14white = GoogleFonts.elMessiri(
    fontSize: 14,
    color: colorApp.whitecolor,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold20white = GoogleFonts.elMessiri(
    fontSize: 20,
    color: colorApp.whitecolor,
    fontWeight: FontWeight.bold,
  );
  static TextStyle bold36white = GoogleFonts.elMessiri(
    fontSize: 36,
    color: colorApp.whitecolor,
    fontWeight: FontWeight.bold,
  );
}
