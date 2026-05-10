import 'package:get/get.dart';

import '../controllers/forgot_new_pass_controller.dart';

class ForgotNewPassBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotNewPassController>(
      () => ForgotNewPassController(),
    );
  }
}
