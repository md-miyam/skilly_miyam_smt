// import 'package:flutter/material.dart';
//
// import 'package:get/get.dart';
//
// import 'app/routes/app_pages.dart';
//
// void main() {
//   runApp(
//     GetMaterialApp(
//       title: "Application",
//       initialRoute: AppPages.INITIAL,
//       getPages: AppPages.routes,
//     ),
//   );
// }
//
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:skilly88/core/const/app_theme.dart';
// import 'package:skilly88/core/routes/app_pages.dart';
// import 'package:skilly88/core/routes/app_routes.dart';
// import 'package:skilly88/core/service/role_service.dart';
// import 'package:skilly88/feature/share/support/chat/controller/chats_controller.dart';
//
//
//
// import 'package:skilly88/feature/theme_change/theme_controller.dart';
//
// void main() {
//   WidgetsFlutterBinding.ensureInitialized();
//   // Initialize RoleService globally
//   Get.put(RoleService());
//   // Initialize ThemeController globally so it persists across the app
//   Get.put(ThemeController());
//   Get.put(ChatController());
//   runApp(const MainApp());
// }
//
// class MainApp extends StatelessWidget {
//   const MainApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final ThemeController themeController = Get.find<ThemeController>();
//
//     return ScreenUtilInit(
//       designSize: const Size(360, 690),
//       builder: (context, child) {
//         return Obx(
//               () => GetMaterialApp(
//             debugShowCheckedModeBanner: false,
//
//             // initialRoute: AppRoutes.contractorProfileSetup,
//             // initialRoute: AppRoutes.businessProfileSetup,
//             //initialRoute: AppRoutes.homeProfileBusiness,
//             //initialRoute: AppRoutes.businessNavigation,
//             // initialRoute: AppRoutes.onboarding,
//             //initialRoute: AppRoutes.waitingApprovalBusiness,
//             //initialRoute: AppRoutes.roleSelection,
//             // home: WaitingBusinessApprovalUI(),
//
//             initialRoute: AppRoutes.splash,
//             getPages: AppPages.pages,
//             theme: AppTheme.lightTheme,
//             darkTheme: AppTheme.darkTheme,
//             themeMode: themeController.currentTheme,
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'app/core/const/app_theme.dart';
import 'app/core/service/theme_change/theme_controller.dart';
import 'app/routes/app_pages.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Global Services
  // Get.put(RoleService());

  // Global Controllers
  Get.put(ThemeController());
  // Get.put(ChatController());

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeController themeController = Get.find<ThemeController>();

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, child) {
        return Obx(
          () => GetMaterialApp(
            title: "Application",
            debugShowCheckedModeBanner: false,

            // Routes
            initialRoute: AppPages.INITIAL,
            getPages: AppPages.routes,

            // Theme
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeController.currentTheme,
          ),
        );
      },
    );
  }
}
