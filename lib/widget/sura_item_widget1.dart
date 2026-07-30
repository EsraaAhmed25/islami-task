import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_style.dart';
import 'package:flutter/material.dart';

class SuraItemWidget1 extends StatelessWidget {
  final String content;

  SuraItemWidget1({super.key, required this.content});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Text(
      content,
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
      style: AppStyle.bold20glob,
    );
  }
}
