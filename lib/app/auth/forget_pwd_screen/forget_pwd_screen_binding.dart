part of 'forget_pwd_screen_view.dart';

class ForgetPwdScreenViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => ForgetPwdScreenViewController());
   }
}