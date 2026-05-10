import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/global/app_snackbar.dart';
import '../../../core/service/network/error/api_response_helper.dart';
import '../../../core/service/network/network_caller/endpoints.dart';
import '../../../core/service/network/service/api_service.dart';
import '../../../routes/app_pages.dart';

class SignUpController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final RxBool isLoading = false.obs;

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  String? selectedRole;

  Future<void> signUp() async {
    if (isLoading.value) return;

    if (!(formKey.currentState?.validate() ?? false)) {
      AppSnackBar.show(
        message: "Please fill in all fields correctly",
        isSuccess: false,
      );
      return;
    }

    if (selectedRole == null || selectedRole!.isEmpty) {
      AppSnackBar.show(
        message: "Please select a role first",
        isSuccess: false,
      );
      return;
    }

    isLoading.value = true;
    try {
      final response = await ApiService.instance.post(Urls.signUp, {
        "fullName": name.text.trim(),
        "email": email.text.trim(),
        "password": password.text,
        "role": selectedRole,
      });

      final responseMap = ApiResponseHelper.asMap(response);
      if (responseMap == null) {
        AppSnackBar.error(ApiResponseHelper.fallbackMessage);
        return;
      }

      final message = ApiResponseHelper.message(responseMap);
      final isSuccess = ApiResponseHelper.isSuccess(responseMap);

      if (isSuccess) {
        AppSnackBar.show(message: message, isSuccess: true);
        Get.offAllNamed(
          Routes.SIGN_UP_OTP,
          arguments: email.text.trim(),
        );
        return;
      }

      AppSnackBar.show(message: message, isSuccess: false);
    } finally {
      isLoading.value = false;
    }
  }

  void navigateToLogin() {
    Get.offAllNamed(Routes.LOGIN);
  }

  @override
  void onInit() {
    final args = Get.arguments;
    if (args is String && args.isNotEmpty) {
      selectedRole = args;
    }
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.onClose();
  }
}
