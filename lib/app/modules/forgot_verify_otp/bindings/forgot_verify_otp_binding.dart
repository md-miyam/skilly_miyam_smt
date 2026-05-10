import 'package:get/get.dart';

import '../controllers/forgot_verify_otp_controller.dart';

class ForgotVerifyOtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotVerifyOtpController>(
      () => ForgotVerifyOtpController(),
    );
  }
}
