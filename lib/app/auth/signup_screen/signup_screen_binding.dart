part of 'signup_screen_view.dart';

class SignupScreenViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => SignupScreenViewController());
   }
}