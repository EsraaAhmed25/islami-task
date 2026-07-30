// import 'package:app_islami/core/App_color.dart';
// import 'package:app_islami/core/App_image.dart';
// import 'package:app_islami/core/App_style.dart';
// import 'package:app_islami/model/hadeeth.dart';
// import 'package:app_islami/widget/hadeeth_text_widget.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
//
// class HadeethWidget extends StatefulWidget {
//   final int index;
//    HadeethWidget({super.key,required this.index});
//
//   @override
//   State<HadeethWidget> createState() => _HadeethWidgetState();
// }
//
// class _HadeethWidgetState extends State<HadeethWidget> {
//   Hadeeth?hadeeth;
//   @override
// void initState()
//   {
//     super.initState();
//     loadHadeethFile();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var width = MediaQuery.of(context).size.width;
//     var height = MediaQuery.of(context).size.height;
//     if (hadeeth==null){
//       loadHadeethFile();
//     }
//     return
//       Container(
//       decoration: BoxDecoration(
//         image: DecorationImage(image: AssetImage(AppImage.HadithCardBackGround)),
//         borderRadius: BorderRadius.circular(24),
//         color: colorApp.globcolor,
//         border: Border.all(width: 2,
//         color: colorApp.globcolor)
//       ),
//       margin: EdgeInsets.only(
//         bottom:height*0.02
//       ),
//
//        child: hadeeth == null?
//            Center( child:  CircularProgressIndicator(color: colorApp.globcolor,),)
//            :
//
//            Column(
//              children: [
//                Padding(
//                  padding:  EdgeInsets.symmetric(
//                    horizontal: width*0.02,
//                    vertical: height*0.01,
//                  ),
//                  child: Row(
//                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                    children: [
//                      Image.asset(AppImage.leftcorner,width: width*0.016,),
//                      Expanded(
//                        child: HadeethTextWidget(
//                          text: hadeeth?.title ?? "",
//                          textStyle: AppStyle.bold24black,
//                        ),
//                      ),
//                    Image.asset(AppImage.rightcorner,width: width*0.016,)
//                    ],
//                  ),
//                ),
//
//                Expanded(
//                  child: SingleChildScrollView(
//                    child: HadeethTextWidget(
//                      text: hadeeth?.content ?? "",
//                      textStyle: AppStyle.bold16black,
//                    ),
//                  ),
//                ),
//                Image.asset(AppImage.Mosque2),
//
//              ],
//            ),
//
//
//           ) ;
//   }
//
//   void loadHadeethFile()async{
//     String hadeethcontent=
//     await rootBundle.loadString("assets/files/hadeeth/h${widget.index}.txt");
//    String title = hadeethcontent.substring(0,hadeethcontent.indexOf("\n"));
//     String content = hadeethcontent.substring(hadeethcontent.indexOf("\n")+1);
//     hadeeth = Hadeeth(content: content, title: title);
//     setState(() {
//
//     });
//
//   }
// }

import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_image.dart';
import 'package:app_islami/core/App_style.dart';
import 'package:app_islami/model/hadeeth.dart';
import 'package:app_islami/widget/hadeeth_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HadeethWidget extends StatefulWidget {
  final int index;

  const HadeethWidget({super.key, required this.index});

  @override
  State<HadeethWidget> createState() => _HadeethWidgetState();
}

class _HadeethWidgetState extends State<HadeethWidget> {
  Hadeeth? hadeeth;

  @override
  void initState() {
    super.initState();
    loadHadeethFile();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImage.HadithCardBackGround),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(24),
        color: colorApp.globcolor,
        border: Border.all(width: 2, color: colorApp.globcolor),
      ),
      margin: EdgeInsets.only(bottom: height * 0.02),
      child: hadeeth == null
          ? Center(child: CircularProgressIndicator(color: colorApp.globcolor))
          : Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.04,
                    vertical: height * 0.015,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset(AppImage.leftcorner, width: width * 0.08),
                      Expanded(
                        child: HadeethTextWidget(
                          text: hadeeth?.title ?? "",
                          textStyle: AppStyle.bold24black,
                        ),
                      ),
                      Image.asset(AppImage.rightcorner, width: width * 0.08),
                    ],
                  ),
                ),

                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.04),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: HadeethTextWidget(
                        text: hadeeth?.content ?? "",
                        textStyle: AppStyle.bold16black,
                      ),
                    ),
                  ),
                ),

                Image.asset(
                  AppImage.Mosque2,
                  // height: height * 0.25,
                  // fit: BoxFit.contain,
                ),
              ],
            ),
    );
  }

  void loadHadeethFile() async {
    String hadeethcontent = await rootBundle.loadString(
      "assets/files/hadeeth/h${widget.index}.txt",
    );
    String title = hadeethcontent
        .substring(0, hadeethcontent.indexOf("\n"))
        .trim();
    String content = hadeethcontent
        .substring(hadeethcontent.indexOf("\n") + 1)
        .trim();

    if (mounted) {
      setState(() {
        hadeeth = Hadeeth(content: content, title: title);
      });
    }
  }
}
