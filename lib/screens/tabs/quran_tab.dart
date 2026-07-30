import 'package:app_islami/core/App_route.dart';
import 'package:app_islami/core/App_style.dart';
import 'package:app_islami/model/quran_resources.dart';
import 'package:app_islami/widget/most_recent_widget.dart';
import 'package:app_islami/widget/sura_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_image.dart';
import 'package:flutter/material.dart';

import '../../cache/shared_prefs_utils.dart';

class QuranTab extends StatefulWidget {
  QuranTab({super.key});

  @override
  State<QuranTab> createState() => _QuranTabState();
}

class _QuranTabState extends State<QuranTab> {
  List<int> filterList = List.generate(114, (index) => index);

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: width * 0.04),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: height * 0.01,
          children: [
            TextField(
              onChanged: (text) {
                print(text);
                searchBySuraName(text);
              },
              style: AppStyle.bold16white,
              cursorColor: colorApp.globcolor,
              decoration: InputDecoration(
                enabledBorder: builttextdecoration(),
                focusedBorder: builttextdecoration(),
                prefixIcon: Image.asset(AppImage.quravicon),
                hintText: "Sura Name",
                hintStyle: AppStyle.bold16white,
              ),
            ),
            MostRecentWidget(),

            Text("Suras List", style: AppStyle.bold16white),
            filterList.isEmpty
                ? Center(
                    child: Text(
                      "No Sura Name Found",
                      style: AppStyle.bold24glob,
                    ),
                  )
                : ListView.separated(
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return InkWell(
                        onTap: () {
                          saveLastSuraIndex(filterList[index]);
                          Navigator.of(context).pushNamed(
                            AppRoute.SuraDetailsScreen1RouteName,
                            arguments: filterList[index],
                          );
                        },
                        child: SuraWidget(index: filterList[index]),
                      );
                      // SuraWidget( index: filterList[index ],);
                    },
                    separatorBuilder: (context, index) {
                      return Divider(
                        indent: width * 0.06,
                        endIndent: width * 0.06,
                        height: height * 0.03,
                        thickness: 3,
                        color: colorApp.whitecolor,
                      );
                    },
                    itemCount: filterList.length,
                  ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder builttextdecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: colorApp.globcolor, width: 2),
    );
  }

  void searchBySuraName(String suraName) {
    List<int> searchList = [];
    for (int i = 0; i < QuranResources.englishQuranSurahList.length; i++) {
      if (QuranResources.englishQuranSurahList[i].toLowerCase().contains(
        suraName.toLowerCase(),
      )) {
        searchList.add(i);
      }
    }
    for (int i = 0; i < QuranResources.arabicAuranSuraList.length; i++) {
      if (QuranResources.arabicAuranSuraList[i].contains(suraName)) {
        searchList.add(i);
      }
    }
    filterList = searchList;
    setState(() {});
  }
}
