import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/LoginApiController.dart';
import 'package:pas_mobile_11pplg2_27/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashcontroller extends GetxController{
  final LoginApiController loginController = Get.find<LoginApiController>();

@override
  void onReady() {
    super.onReady();
    checkLogin();
  }

  Future<void> checkLogin() async {
    print("SplashController: checkLogin running");
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
      final loginType = prefs.getString("loginType") ?? "";
      final token = prefs.getString("token") ?? "";

      print("isLoggedIn: $isLoggedIn, loginType: $loginType, token: $token");

      await Future.delayed(const Duration(seconds: 2));

      if (!isLoggedIn || loginType != "api" || token.isEmpty) {
        print("Navigating to LOGIN");
        Get.offAllNamed(AppRoutes.login);
        return;
      }

      print("Login valid, load user data");
      await loginController.loadUserDataFromPrefs();
      Get.offAllNamed(AppRoutes.main);
    } catch (e) {
      print("Error Splashscreen: $e");
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
