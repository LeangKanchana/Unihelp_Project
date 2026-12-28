import 'package:get/get.dart';
import 'package:unihlep_project/app/auth/forget_pwd_opt/forget_pwd_opt_view.dart';
import 'package:unihlep_project/app/auth/forget_pwd_screen/forget_pwd_screen_view.dart';
import 'package:unihlep_project/app/auth/login_screen/login_screen_view.dart';
import 'package:unihlep_project/app/auth/pwd_reseted/pwd_reseted_view.dart';
import 'package:unihlep_project/app/auth/reset_pwd_screen/reset_pwd_screen_view.dart';
import 'package:unihlep_project/app/auth/signup_screen/signup_screen_view.dart';
import 'package:unihlep_project/app/auth/verify_email_otp/verify_email_otp_view.dart';
import 'package:unihlep_project/app/routes/app_routes.dart';
import 'package:unihlep_project/app/screens/splash_screen/onboarding_screen/onboarding_screen_view.dart';
import 'package:unihlep_project/app/screens/splash_screen/splash_screen/splash_screen_view.dart';

class AppPages {
  static List<GetPage<dynamic>> getPages = [
    //splash screen
    GetPage(
      name: AppRoutes.splashScreen,
      page: () => SplashScreenView(),
      binding: SplashScreenViewBinding(),
    ),
    GetPage(
      name: '/onboarding',
      page: () => OnboardingScreenView(),
      binding: OnboardingScreenViewBinding(),
      transition: Transition.fadeIn,
    ),

    //auth screens
    GetPage(
      name: AppRoutes.loginScreen,
      page: () => LoginScreenView(),
      binding: LoginScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.signupScreen,
      page: () => SignupScreenView(),
      binding: SignupScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.veriftyEmail,
      page: () => VerifyEmailOtpView(),
      binding: VerifyEmailOtpViewBinding(),
    ),
    GetPage(
      name: AppRoutes.forgetPwdScreen,
      page: () => ForgetPwdScreenView(),
      binding: ForgetPwdScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.forgetPwdOtp,
      page: () => ForgetPwdOptView(),
      binding: ForgetPwdOptViewBinding(),
    ),
    GetPage(
      name: AppRoutes.resetPwdScreen,
      page: () => ResetPwdScreenView(),
      binding: ResetPwdScreenViewBinding(),
    ),
    GetPage(
      name: AppRoutes.pwdReseted,
      page: () => PwdResetedView(),
      binding: PwdResetedViewBinding(),
    ),
  ];
}
