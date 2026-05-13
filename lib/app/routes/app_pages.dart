import 'package:get/get.dart';

import '../modules/bottom_nev/bindings/bottom_nev_binding.dart';
import '../modules/bottom_nev/views/bottom_nev_view.dart';
import '../modules/forgot_new_pass/bindings/forgot_new_pass_binding.dart';
import '../modules/forgot_new_pass/views/forgot_new_pass_view.dart';
import '../modules/forgot_pass_email/bindings/forgot_pass_email_binding.dart';
import '../modules/forgot_pass_email/views/forgot_pass_email_view.dart';
import '../modules/forgot_verify_otp/bindings/forgot_verify_otp_binding.dart';
import '../modules/forgot_verify_otp/views/forgot_verify_otp_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/login/bindings/login_binding.dart';
import '../modules/login/views/login_view.dart';
import '../modules/on_boarding/bindings/on_boarding_binding.dart';
import '../modules/on_boarding/views/on_boarding_view.dart';
import '../modules/professional/bindings/professional_binding.dart';
import '../modules/professional/views/professional_view.dart';
import '../modules/profile/bindings/profile_binding.dart';
import '../modules/profile/views/profile_view.dart';
import '../modules/role_selection/bindings/role_selection_binding.dart';
import '../modules/role_selection/views/role_selection_view.dart';
import '../modules/sign_up/bindings/sign_up_binding.dart';
import '../modules/sign_up/views/sign_up_view.dart';
import '../modules/sign_up_otp/bindings/sign_up_otp_binding.dart';
import '../modules/sign_up_otp/views/sign_up_otp_view.dart';
import '../modules/sign_up_success/bindings/sign_up_success_binding.dart';
import '../modules/sign_up_success/views/sign_up_success_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/splash/views/splash_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileView(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: _Paths.SPLASH,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.ON_BOARDING,
      page: () => const OnBoardingView(),
      binding: OnBoardingBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN,
      page: () => const LoginView(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: _Paths.ROLE_SELECTION,
      page: () => const RoleSelectionView(),
      binding: RoleSelectionBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP,
      page: () => const SignUpView(),
      binding: SignUpBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP_OTP,
      page: () => const SignUpOtpView(),
      binding: SignUpOtpBinding(),
    ),
    GetPage(
      name: _Paths.SIGN_UP_SUCCESS,
      page: () => const SignUpSuccessView(),
      binding: SignUpSuccessBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_PASS_EMAIL,
      page: () => const ForgotPassEmailView(),
      binding: ForgotPassEmailBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_VERIFY_OTP,
      page: () => const ForgotVerifyOtpView(),
      binding: ForgotVerifyOtpBinding(),
    ),
    GetPage(
      name: _Paths.FORGOT_NEW_PASS,
      page: () => const ForgotNewPassView(),
      binding: ForgotNewPassBinding(),
    ),
    GetPage(
      name: _Paths.BOTTOM_NEV,
      page: () => const BottomNevView(),
      binding: BottomNevBinding(),
    ),
    GetPage(
      name: _Paths.PROFESSIONAL,
      page: () => const ProfessionalView(),
      binding: ProfessionalBinding(),
    ),
  ];
}
