import 'package:flutter/material.dart';
import '../../core/App_image.dart';
import '../../core/App_style.dart'; // 👈 تأكدي من مسار الصور عندك

class SebhaTab extends StatefulWidget {
  const SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

class _SebhaTabState extends State<SebhaTab> {
  int counter = 0;
  int azkarIndex = 0;
  double angle = 0; // زاوية دوران الجسم

  final List<String> azkar = [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
  ];

  void _onSebhaClicked() {
    setState(() {
      counter++;
      angle += 0.2; // دوران الجسم فقط

      if (counter == 33) {
        counter = 0;
        azkarIndex = (azkarIndex + 1) % azkar.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),

        Text("سَبِّحِ اسْمَ رَبِّكَ الأعلى", style: AppStyle.bold36white),

        // ),
        const Spacer(),

        // منطقة السبحة كاملة
        Center(
          child: GestureDetector(
            onTap: _onSebhaClicked,
            child: SizedBox(
              width: 300,
              height: 360, // ارتفاع يكفي رأس وجسم السبحة معاً
              child: Stack(
                alignment: Alignment.topCenter,
                children: [
                  // 1. رأس السبحة (ثابت لا يدور)
                  Positioned(
                    top: 0,
                    child: Image.asset(
                      AppImage.sebhaHead, // 👈 اسم صورة رأس السبحة عندك
                      height: 80,
                    ),
                  ),

                  // 2. جسم السبحة (يدور عند الضغط)
                  Positioned(
                    top: 50, // مسافة ينزل بيها تحت الرأس ليركبوا على بعض
                    child: AnimatedRotation(
                      turns: angle,
                      duration: const Duration(milliseconds: 300),
                      child: Image.asset(
                        AppImage.sebhaBody, // 👈 اسم صورة خرز/دائرة السبحة عندك
                        width: 300,
                        height: 300,
                      ),
                    ),
                  ),

                  // 3. النص والعداد في المنتصف (ثابتين)
                  Positioned(
                    top: 150,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          azkar[azkarIndex],
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '$counter',
                          style: const TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        const Spacer(),
      ],
    );
  }
}
