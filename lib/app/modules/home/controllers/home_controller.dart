import 'package:get/get.dart';
import '../../../core/global/app_snackbar.dart';
import '../../../core/service/network/error/api_response_helper.dart';
import '../../../core/service/network/network_caller/endpoints.dart';
import '../../../core/service/network/service/api_service.dart';
import '../../../core/service/storage/secure/storage.dart';
import '../../../routes/app_pages.dart';

class HomeController extends GetxController {
  final RxBool isLoggingOut = false.obs;

  Future<void> logout() async {
    if (isLoggingOut.value) return;

    isLoggingOut.value = true;
    try {
      final response = await ApiService.instance.post(Urls.logout, {});
      final responseMap = ApiResponseHelper.asMap(response);

      if (responseMap == null) {
        AppSnackBar.error(ApiResponseHelper.fallbackMessage);
        return;
      }

      final message = ApiResponseHelper.message(responseMap);
      final isSuccess = ApiResponseHelper.isSuccess(responseMap);
      AppSnackBar.show(message: message, isSuccess: isSuccess);

      if (!isSuccess) return;

      await SecureStorageService().delete(SecureStorageService.token);
      Get.offAllNamed(Routes.LOGIN);
    } finally {
      isLoggingOut.value = false;
    }
  }

  @override
  void onClose() {
    super.onClose();
  }
}
