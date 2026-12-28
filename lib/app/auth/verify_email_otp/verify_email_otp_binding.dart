part of 'verify_email_otp_view.dart';

class VerifyEmailOtpViewBinding extends Bindings {

   @override
   void dependencies() {
       Get.lazyPut(() => VerifyEmailOtpViewController());
   }
}