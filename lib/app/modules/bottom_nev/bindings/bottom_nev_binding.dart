import 'package:get/get.dart';
import '../../home/controllers/home_controller.dart';
import '../controllers/bottom_nev_controller.dart';

class BottomNevBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BottomNevController>(
      () => BottomNevController(),
    );
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );
  }
}
