import 'package:get/get.dart';

import '../../../routes/app_pages.dart';

enum UserRole { business, professional }

class RoleSelectionController extends GetxController {
  final Rxn<UserRole> selectedRole = Rxn<UserRole>();

  bool get isRoleSelected => selectedRole.value != null;

  void selectRole(UserRole role) {
    selectedRole.value = role;
  }

  void navigateToSignUp() {
    final selected = selectedRole.value;
    if (selected == null) return;

    final role = selected == UserRole.business ? "BUSINESS" : "PROFESSIONAL";
    Get.offAllNamed(Routes.SIGN_UP, arguments: role);
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
