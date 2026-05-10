import 'package:get/get.dart';
import '../../../routes/app_pages.dart';

class SignUpSuccessController extends GetxController {
  void navigateToLogin() {
    Get.offAllNamed(Routes.LOGIN);
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
