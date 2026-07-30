import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_image.dart';
import 'package:app_islami/core/App_style.dart';
import 'package:app_islami/model/quran_resources.dart';
import 'package:app_islami/providers/mst_recent_provider.dart';
import 'package:app_islami/widget/sura_item_widget.dart';
import 'package:app_islami/widget/sura_item_widget1.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/App_route.dart';

class SuraDetailsScreen1 extends StatefulWidget {
  SuraDetailsScreen1({super.key});

  @override
  State<SuraDetailsScreen1> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen1> {
  String verses = "";
  late MstRecentProvider mostRecentProvider;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;
    mostRecentProvider = Provider.of<MstRecentProvider>(context);
    if (verses.isEmpty) {
      loadSuraFile(index);
    }
    // List<String> verse=[];

    return Scaffold(
      backgroundColor: colorApp.blackcolor,
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: colorApp.blackcolor,
        leading: IconButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          icon: Icon(Icons.arrow_back, color: colorApp.globcolor),
        ),
        title: Text(
          QuranResources.englishQuranSurahList[index],
          style: AppStyle.bold24glob,
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).pushNamed(AppRoute.SuraDetailsScreenRouteName);
            },
            icon: Icon(Icons.import_contacts, color: colorApp.globcolor),
          ),
        ],
      ),
      body: Stack(
        children: [
          Image.asset(
            AppImage.backsura,
            height: double.infinity,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04),
            child: Column(
              spacing: height * 0.05,
              children: [
                SizedBox(height: height * 0.01),
                Text(
                  QuranResources.arabicAuranSuraList[index],
                  style: AppStyle.bold24glob,
                ),
                Expanded(
                  child: verses.isEmpty
                      ? Center(
                          child: CircularProgressIndicator(
                            color: colorApp.globcolor,
                          ),
                        )
                      : ListView(children: [SuraItemWidget1(content: verses)]),
                ),
                SizedBox(height: height * 0.08),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    mostRecentProvider.getMostRecentList();
  }

  void loadSuraFile(int index) async {
    String fileCount = await rootBundle.loadString(
      "assets/files/quran/${index + 1}.txt",
    );
    List<String> lines = fileCount.split("\n");
    for (int i = 0; i < lines.length; i++) {
      lines[i] += "[${i + 1}]";
    }
    verses = lines.join("");
    Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
