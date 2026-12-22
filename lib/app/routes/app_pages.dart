import 'package:get/get.dart';
import 'package:unihlep_project/app/routes/app_routes.dart';
import 'package:unihlep_project/app/screens/splash_screen/splash_screen/splash_screen_view.dart';

class AppPages {
  static List<GetPage<dynamic>> getPages = [
    GetPage(
      name: AppRoutes.splashScreen,
      page: () => SplashScreenView(),
      binding: SplashScreenViewBinding(),
    ),
  ];
}
