part of 'reset_pwd_screen_view.dart';

class ResetPwdScreenViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => ResetPwdScreenViewController());
   }
}