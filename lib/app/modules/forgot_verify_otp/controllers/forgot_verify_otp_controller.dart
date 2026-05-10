import 'dart:async';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../../core/global/app_snackbar.dart';
import '../../../core/service/network/error/api_response_helper.dart';
import '../../../core/service/network/network_caller/endpoints.dart';
import '../../../core/service/network/service/api_service.dart';
import '../../../routes/app_pages.dart';

class ForgotVerifyOtpController extends GetxController {
  final formKey = GlobalKey<FormState>();
  final TextEditingController otpController = TextEditingController();
  final RxBool isVerifying = false.obs;
  final RxInt secondsRemaining = 5.obs;
  final RxBool canResend = false.obs;
  Timer? _timer;
  String? email;

  Future<void> verifyOtp() async {
    if (isVerifying.value) return;

    if (!(formKey.currentState?.validate() ?? false)) {
      AppSnackBar.show(
        message: "Please enter a valid OTP",
        isSuccess: false,
      );
      return;
    }

    final otp = otpController.text.trim();
    if (otp.isEmpty || otp.length != 4) {
      AppSnackBar.show(
        message: "Please enter a valid 4-digit OTP",
        isSuccess: false,
      );
      return;
    }

    if (email == null || email!.isEmpty) {
      AppSnackBar.error("Email not found. Please try again.");
      return;
    }

    isVerifying.value = true;
    try {
      final response = await ApiService.instance.post(Urls.verifyOTP, {
        "email": email,
        "otp": int.tryParse(otp) ?? otp,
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
        Routes.FORGOT_NEW_PASS,
        arguments: {
          "email": email,
          "otp": otp,
        },
      );
    } finally {
      isVerifying.value = false;
    }
  }

  Future<void> resendOtp() async {
    if (!canResend.value) return;

    if (email == null || email!.isEmpty) {
      AppSnackBar.error("Email not found. Please try again.");
      return;
    }

    final response = await ApiService.instance.post(Urls.resendOtp, {
      "email": email,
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
      startTimer();
    }
  }

  void startTimer() {
    secondsRemaining.value = 5;
    canResend.value = false;
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
        canResend.value = true;
        _timer?.cancel();
      }
    });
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
    startTimer();
  }

  @override
  void onClose() {
    _timer?.cancel();
    otpController.dispose();
    super.onClose();
  }
}
