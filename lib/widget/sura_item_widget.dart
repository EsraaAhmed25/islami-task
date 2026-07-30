import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_style.dart';
import 'package:flutter/material.dart';

class SuraItemWidget extends StatelessWidget {
  final String content;
  final int index;

  SuraItemWidget({super.key, required this.content, required this.index});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Container(
      margin: EdgeInsets.symmetric(horizontal: width * 0.04),
      padding: EdgeInsets.symmetric(
        vertical: height * 0.02,
        horizontal: width * 0.02,
      ),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: colorApp.globcolor, width: 2),
      ),
      child: Text(
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
        "[${index + 1}]$content",
        style: AppStyle.bold20glob,
      ),
    );
  }
}
