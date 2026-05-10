import 'package:get/get.dart';

import '../controllers/forgot_pass_email_controller.dart';

class ForgotPassEmailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPassEmailController>(
      () => ForgotPassEmailController(),
    );
  }
}
