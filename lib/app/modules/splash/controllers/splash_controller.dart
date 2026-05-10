import 'package:get/get.dart';
import '../../../core/service/storage/secure/storage.dart';
import '../../../routes/app_pages.dart';

class SplashController extends GetxController {
  // CONFIG
  static const Duration splashDuration = Duration(seconds: 2);

  // LIFECYCLE
  @override
  void onReady() {
    super.onReady();
    _initSplashFlow();
  }

  @override
  void onClose() {
    super.onClose();
  }

  // INIT FLOW
  void _initSplashFlow() {
    _startTimer();
  }

  // TIMER
  void _startTimer() {
    Future.delayed(splashDuration, () => _navigateToNextScreen());
  }

  // NAVIGATION
  Future<void> _navigateToNextScreen() async {
    final token = await SecureStorageService().get(SecureStorageService.token);
    if (token != null && token.isNotEmpty) {
      Get.offAllNamed(Routes.HOME);
      return;
    }

    Get.offAllNamed(Routes.ON_BOARDING);
  }
}
