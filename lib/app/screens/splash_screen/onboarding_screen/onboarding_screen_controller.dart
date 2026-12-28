part of 'onboarding_screen_view.dart';

class OnboardingPage {
  const OnboardingPage({
    required this.image,
    required this.imageHeight,
    required this.title,
    required this.subtitle,
  });

  final String image;
  final double imageHeight;
  final String title;
  final String subtitle;
}

class OnboardingScreenViewController extends GetxController {
  static const _nextRoute = '/home';

  final pageController = PageController();
  final page = 0.obs;

  final pages = const [
    OnboardingPage(
      image: 'assets/images/splash_img/onb_search.png',
      imageHeight: 180,
      title: 'Discover Universities',
      subtitle: 'Browse sample university profiles across Cambodia.',
    ),
    OnboardingPage(
      image: 'assets/images/splash_img/onb_map.png',
      imageHeight: 200,
      title: 'Explore the map',
      subtitle: 'Tap markers on the Roadmap to find university.',
    ),
    OnboardingPage(
      image: 'assets/images/splash_img/onb_chat.png',
      imageHeight: 180,
      title: 'Ask UniHelp AI',
      subtitle: 'Get quick answer about University.',
    ),
  ];

  bool get isLastPage => page.value == pages.length - 1;

  void next() {
    if (isLastPage) {
      finish();
      return;
    }
    goToPage(page.value + 1);
  }

  void goToPage(int index) {
    pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void finish() => Get.offAllNamed(_nextRoute);

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
