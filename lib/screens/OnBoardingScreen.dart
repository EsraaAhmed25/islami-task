import 'package:app_islami/core/App_color.dart';
import 'package:app_islami/core/App_image.dart';
import 'package:app_islami/core/App_route.dart';
import 'package:app_islami/screens/home_screen.dart';
import 'package:flutter/material.dart';
import '../model/onboarding_model.dart';
import '../widget/OnBoardingPage.dart';

class OnBoardingScreen extends StatefulWidget {
  static const String routeName = 'onboarding';

  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController controller = PageController();
  int currentIndex = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorApp.blackcolor,
      body: SafeArea(
        child: Column(
          children: [
            Image.asset(AppImage.img_header),
            Expanded(
              child: PageView.builder(
                controller: controller,
                itemCount: pages.length,
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardingPage(
                    image: pages[index].image,
                    title: pages[index].title,
                    description: pages[index].description,
                  );
                },
              ),
            ),

            // مؤشرات الصفحات (Dots)
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(pages.length, (index) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  margin: const EdgeInsets.all(4),
                  width: currentIndex == index ? 20 : 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: currentIndex == index
                        ? colorApp.globcolor
                        : colorApp.whitecolor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                );
              }),
            ),

            const SizedBox(height: 20),

            // زر الانتقال
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (currentIndex == pages.length - 1) {
                      Navigator.pushReplacementNamed(
                        context,
                        AppRoute.homeRouteName,
                      );
                    } else {
                      if (controller.hasClients) {
                        controller.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeIn,
                        );
                      }
                    }
                  },
                  child: Text(
                    currentIndex == pages.length - 1 ? "Get Started" : "Next",
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
