import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_image.dart';
import 'package:app_islami/core/App_route.dart';
import 'package:app_islami/core/App_style.dart';
import 'package:app_islami/model/quran_resources.dart';
import 'package:app_islami/widget/sura_item_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SuraDetailsScreen extends StatefulWidget {
  SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  List<String> verses = [];

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    int index = ModalRoute.of(context)?.settings.arguments as int;
    if (verses.isEmpty) {
      loadSuraFile(index);
    }
    // List<String> verse=[];

    return Scaffold(
      // backgroundColor: colorApp.blackcolor,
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
              ).pushNamed(AppRoute.SuraDetailsScreen1RouteName);
            },
            icon: Icon(Icons.import_contacts, color: colorApp.globcolor),
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          color: colorApp.blackcolor,
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(AppImage.backsura),
          ),
        ),
        child: Column(
          //  crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: height * 0.001,
          children: [
            SizedBox(height: height * 0.02),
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
                  : ListView.separated(
                      itemBuilder: (context, index) {
                        return SuraItemWidget(
                          content: verses[index],
                          index: index,
                        );
                      },
                      separatorBuilder: (context, index) {
                        return SizedBox(height: height * 0.02);
                      },
                      itemCount: verses.length,
                    ),
            ),
            SizedBox(height: height * 0.08),
          ],
        ),
      ),
    );
  }

  void loadSuraFile(int index) async {
    String fileCount = await rootBundle.loadString(
      "assets/files/quran/${index + 1}.txt",
    );
    List<String> lines = fileCount.split("\n");
    verses = lines;
    await Future.delayed(Duration(seconds: 1));
    setState(() {});
  }
}
