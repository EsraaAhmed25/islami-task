import '../core/app_image.dart';

class OnboardingModel {
  final String image;
  final String title;
  final String description;

  OnboardingModel({
    required this.title,
    required this.image,
    required this.description,
  });
}

List<OnboardingModel> pages = [
  OnboardingModel(
    image: AppImage.Group,
    title: "",
    description: "Welcome To Islmi App",
  ),
  OnboardingModel(
    image: AppImage.kabba,
    title: "Welcome To Islami",
    description: "We Are Very Excited To Have You In \nOur Community",
  ),
  OnboardingModel(
    image: AppImage.welcome,
    title: "Reading the Quran",
    description: "Read, and your Lord is the Most Generous",
  ),
  OnboardingModel(
    image: AppImage.bearish,
    title: "Bearish",
    description: "Praise the name of your Lord, the Most\n High",
  ),
  OnboardingModel(
    image: AppImage.radio,
    title: "Holy Quran Radio",
    description:
        "You can listen to the Holy Quran\nRadio through the application for free and easily",
  ),
];
