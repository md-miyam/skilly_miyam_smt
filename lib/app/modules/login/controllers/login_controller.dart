import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/global/app_snackbar.dart';
import '../../../core/service/network/error/api_response_helper.dart';
import '../../../core/service/network/network_caller/endpoints.dart';
import '../../../core/service/network/service/api_service.dart';
import '../../../core/service/storage/secure/storage.dart';
import '../../../routes/app_pages.dart';

class LoginController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final RxBool isLoading = false.obs;

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  Future<void> login() async {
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
      final response = await ApiService.instance.post(Urls.login, {
        "email": email.text.trim(),
        "password": password.text,
      });

      final responseMap = ApiResponseHelper.asMap(response);

      if (responseMap == null) {
        AppSnackBar.error(ApiResponseHelper.fallbackMessage);
        return;
      }

      final message = ApiResponseHelper.message(responseMap);
      final token = ApiResponseHelper.token(responseMap);
      final isSuccess = ApiResponseHelper.isSuccess(responseMap);

      if (isSuccess && token != null && token.isNotEmpty) {
        await SecureStorageService().set(SecureStorageService.token, token);
        AppSnackBar.show(message: message, isSuccess: true);
        navigateToBottomNav();
        return;
      }

      AppSnackBar.show(message: message, isSuccess: false);
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToForgotPassEmail() {
    Get.toNamed(Routes.FORGOT_PASS_EMAIL);
  }

  void navigateToRoleSelection() {
    Get.offAllNamed(Routes.ROLE_SELECTION);
  }

  void navigateToBottomNav() {
    Get.offAllNamed(Routes.BOTTOM_NEV);
  }

  @override
  void onClose() {
    email.dispose();
    password.dispose();
    super.onClose();
  }
}
