import 'package:app_islami/core/App_image.dart';
import 'package:app_islami/core/App_route.dart';
import 'package:app_islami/core/App_style.dart';
import 'package:app_islami/model/quran_resources.dart';
import 'package:flutter/material.dart';

class SuraWidget extends StatelessWidget {
  final int index;

  const SuraWidget({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(AppRoute.SuraDetailsScreenRouteName, arguments: index);
      },
      child: Row(
        spacing: width * 0.04,
        children: [
          Stack(
            alignment: AlignmentGeometry.center,
            children: [
              Image.asset(AppImage.img_sur_number),
              Text('${index + 1}', style: AppStyle.bold16white),
            ],
          ),
          Column(
            spacing: height * 0.01,
            children: [
              Text(
                QuranResources.englishQuranSurahList[index],
                style: AppStyle.bold20white,
              ),

              Text(
                "${QuranResources.ayaNumberList[index]} verses",
                style: AppStyle.bold20white,
              ),
            ],
          ),
          Spacer(),
          Text(
            QuranResources.arabicAuranSuraList[index],
            style: AppStyle.bold14white,
          ),
        ],
      ),
    );
  }
}
