import 'dart:async';

import 'package:get/get.dart';

import '../../../core/service/storage/secure/storage.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  // CONFIG
  static const Duration splashDuration = Duration(seconds: 2);

  // TIMER
  Timer? _timer;

  // LIFECYCLE
  @override
  void onReady() {
    super.onReady();
    _initSplashFlow();
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }

  // INIT FLOW
  void _initSplashFlow() {
    _startTimer();
  }

  // TIMER
  void _startTimer() {
    _timer = Timer(
      splashDuration,
      _navigateToNextScreen,
    );
  }

  // NAVIGATION
  Future<void> _navigateToNextScreen() async {
    final token = await SecureStorageService().get(
      SecureStorageService.token,
    );

    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(Routes.BOTTOM_NEV);
      return;
    }

    Get.offAllNamed(Routes.ON_BOARDING);
  }
}