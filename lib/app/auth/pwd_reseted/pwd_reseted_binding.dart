part of 'pwd_reseted_view.dart';

class PwdResetedViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => PwdResetedViewController());
   }
}