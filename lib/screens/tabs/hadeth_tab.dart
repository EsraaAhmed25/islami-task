import 'package:app_islami/widget/hadeeth_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_image.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class HadethTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return CarouselSlider(
      options: CarouselOptions(height: height * 0.66, enlargeCenterPage: true),

      items: List.generate(50, (index) => index + 1).map((index) {
        return HadeethWidget(index: index);
      }).toList(),
    );
  }
}
