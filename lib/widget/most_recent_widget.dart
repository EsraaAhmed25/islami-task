import 'package:app_islami/cache/shared_prefs_utils.dart';
import 'package:app_islami/core/App_route.dart';
import 'package:app_islami/model/quran_resources.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/App_color.dart';
import '../core/App_image.dart';
import '../core/App_style.dart';
import '../providers/mst_recent_provider.dart';

class MostRecentWidget extends StatefulWidget {
  MostRecentWidget({super.key});

  @override
  State<MostRecentWidget> createState() => _MostRecentWidgetState();
}

class _MostRecentWidgetState extends State<MostRecentWidget> {
  late MstRecentProvider mostRecentProvider;

  // List<int> mostRecentList =[];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(((timeStamp) {
      mostRecentProvider.getMostRecentList();
    }));
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    mostRecentProvider = Provider.of<MstRecentProvider>(context);
    return Visibility(
      visible: mostRecentProvider.mostRecentList.isNotEmpty,
      child: Column(
        spacing: height * 0.01,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Most Recently", style: AppStyle.bold16white),
          SizedBox(
            height: height * 0.18,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return InkWell(
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      AppRoute.SuraDetailsScreen1RouteName,
                      arguments: mostRecentProvider.mostRecentList[index],
                    );
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: colorApp.globcolor,
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Text(
                              QuranResources
                                  .englishQuranSurahList[mostRecentProvider
                                  .mostRecentList[index]],
                              style: AppStyle.bold24black,
                            ),
                            Text(
                              QuranResources
                                  .arabicAuranSuraList[mostRecentProvider
                                  .mostRecentList[index]],
                              style: AppStyle.bold24black,
                            ),
                            Text(
                              "${QuranResources.ayaNumberList[mostRecentProvider.mostRecentList[index]]} verses",
                              style: AppStyle.bold14black,
                            ),
                          ],
                        ),
                        Image.asset(AppImage.reading),
                      ],
                    ),
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(width: width * 0.04);
              },
              itemCount: mostRecentProvider.mostRecentList.length,
            ),
          ),
        ],
      ),
    );
  }
}
