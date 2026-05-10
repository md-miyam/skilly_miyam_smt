import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/global/app_snackbar.dart';
import '../../../core/service/network/error/api_response_helper.dart';
import '../../../core/service/network/network_caller/endpoints.dart';
import '../../../core/service/network/service/api_service.dart';
import '../../../routes/app_pages.dart';

class ForgotNewPassController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final RxBool isLoading = false.obs;
  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  String? email;

  Future<void> changePassword() async {
    if (isLoading.value) return;

    if (!(formKey.currentState?.validate() ?? false)) {
      AppSnackBar.show(
        message: "Please fill in all fields correctly",
        isSuccess: false,
      );
      return;
    }

    if (email == null || email!.isEmpty) {
      AppSnackBar.show(
        message: "Email not found. Please try again.",
        isSuccess: false,
      );
      return;
    }

    if (newPassword.text.trim() != confirmPassword.text.trim()) {
      AppSnackBar.show(
        message: "Password and Confirm Password must be same",
        isSuccess: false,
      );
      return;
    }

    isLoading.value = true;
    try {
      final response = await ApiService.instance.post(Urls.resetPassword, {
        "email": email,
        "password": newPassword.text.trim(),
      });

      final responseMap = ApiResponseHelper.asMap(response);
      if (responseMap == null) {
        AppSnackBar.error(ApiResponseHelper.fallbackMessage);
        return;
      }

      final message = ApiResponseHelper.message(responseMap);
      final isSuccess = ApiResponseHelper.isSuccess(responseMap);
      AppSnackBar.show(message: message, isSuccess: isSuccess);

      if (isSuccess) {
        Get.offAllNamed(Routes.LOGIN);
      }
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    final args = Get.arguments;
    if (args is String && args.isNotEmpty) {
      email = args;
    } else if (args is Map && args["email"] is String) {
      email = args["email"] as String;
    }
    super.onInit();
  }

  @override
  void onClose() {
    newPassword.dispose();
    confirmPassword.dispose();
    super.onClose();
  }
}
