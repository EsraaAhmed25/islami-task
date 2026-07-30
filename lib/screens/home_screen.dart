import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_image.dart';
import 'package:app_islami/screens/tabs/hadeth_tab.dart';
import 'package:app_islami/screens/tabs/quran_tab.dart';
import 'package:app_islami/screens/tabs/radio_tab.dart';
import 'package:app_islami/screens/tabs/sebha_tab.dart';
import 'package:app_islami/screens/tabs/time_tab.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // const HomeScreen({super.key});
  int selectindex = 0;
  List<Widget> tabeLaist = [
    QuranTab(),
    HadethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  List<String> backdrondImages = [
    AppImage.quran,
    AppImage.Hadeth,
    AppImage.sebah_back,
    AppImage.radio_bg,
    AppImage.radio_bg,
  ];

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        Image.asset(
          backdrondImages[selectindex],
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.fill,
        ),
        Scaffold(
          backgroundColor: colorApp.transparent,
          bottomNavigationBar: Theme(
            data: Theme.of(context).copyWith(canvasColor: colorApp.globcolor),
            child: BottomNavigationBar(
              currentIndex: selectindex,
              onTap: (index) {
                selectindex = index;
                setState(() {});
              },
              showSelectedLabels: true,

              // selectedItemColor: colorApp.whitecolor,
              // unselectedItemColor: colorApp.blackcolor,
              backgroundColor: colorApp.globcolor,
              items: [
                builtBottomNavigationBarItem(
                  icon: AppImage.icquran,
                  label: " Quran",
                  index: 0,
                ),
                builtBottomNavigationBarItem(
                  icon: AppImage.hadeth,
                  label: "Hadeth",
                  index: 1,
                ),
                builtBottomNavigationBarItem(
                  icon: AppImage.icsebha,
                  label: "Sebha",
                  index: 2,
                ),
                builtBottomNavigationBarItem(
                  icon: AppImage.icradio,
                  label: "Radio",
                  index: 3,
                ),
                builtBottomNavigationBarItem(
                  icon: AppImage.ictime,
                  label: "Time",
                  index: 4,
                ),
              ],
            ),
          ),
          body: SafeArea(
            child: Column(
              spacing: height * 0.01,
              children: [
                Image.asset(AppImage.img_header),
                Expanded(child: tabeLaist[selectindex]),
              ],
            ),
          ),
        ),
      ],
    );
  }

  BottomNavigationBarItem builtBottomNavigationBarItem({
    required String icon,
    required String label,
    required int index,
  }) {
    return BottomNavigationBarItem(
      icon: selectindex == index
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: colorApp.blackbgcolor,
                borderRadius: BorderRadiusGeometry.circular(66),
              ),
              child: ImageIcon(AssetImage(icon)),
            )
          : ImageIcon(AssetImage(icon)),
      label: label,
    );
  }
}
