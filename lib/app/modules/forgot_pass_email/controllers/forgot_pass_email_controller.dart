import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/global/app_snackbar.dart';
import '../../../core/service/network/error/api_response_helper.dart';
import '../../../core/service/network/network_caller/endpoints.dart';
import '../../../core/service/network/service/api_service.dart';
import '../../../routes/app_pages.dart';

class ForgotPassEmailController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final RxBool isLoading = false.obs;

  final TextEditingController email = TextEditingController();
  
  Future<void> sendCode() async {
    if (isLoading.value) return;

    if (!(formKey.currentState?.validate() ?? false)) {
      AppSnackBar.show(
        message: "Please fill in all fields correctly",
        isSuccess: false,
      );
      return;
    }

    isLoading.value = true;
    try {
      final response = await ApiService.instance.post(Urls.forgotPassword, {
        "email": email.text.trim(),
      });

      final responseMap = ApiResponseHelper.asMap(response);
      if (responseMap == null) {
        AppSnackBar.error(ApiResponseHelper.fallbackMessage);
        return;
      }

      final message = ApiResponseHelper.message(responseMap);
      final isSuccess = ApiResponseHelper.isSuccess(responseMap);

      AppSnackBar.show(message: message, isSuccess: isSuccess);
      if (!isSuccess) return;

      Get.offAllNamed(
        Routes.FORGOT_VERIFY_OTP,
        arguments: email.text.trim(),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    email.dispose();
    super.onClose();
  }
}
