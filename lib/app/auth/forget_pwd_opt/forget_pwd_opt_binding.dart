part of 'forget_pwd_opt_view.dart';

class ForgetPwdOptViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => ForgetPwdOptViewController());
   }
}