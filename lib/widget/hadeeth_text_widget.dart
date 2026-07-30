import 'package:flutter/material.dart';

class HadeethTextWidget extends StatelessWidget {
  final String text;

  final TextStyle textStyle;

  HadeethTextWidget({super.key, required this.textStyle, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: textStyle);
  }
}
