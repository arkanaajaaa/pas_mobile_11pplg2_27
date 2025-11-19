import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/routes/routes.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashcontroller extends GetxController {
  @override
  void onReady() {
    super.onReady();
    checkLogin();
  }

  Future<void> checkLogin() async {
    print("SplashController: checkLogin running");
    
    try {
      // Tunggu 2 detik untuk splash screen
      await Future.delayed(const Duration(seconds: 2));
      
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;
      final loginType = prefs.getString("loginType") ?? "";
      final token = prefs.getString("token") ?? "";

      print("isLoggedIn: $isLoggedIn, loginType: $loginType, token: $token");

      // Jika sudah login dan token valid
      if (isLoggedIn && loginType == "api" && token.isNotEmpty) {
        print("Login valid, navigating to MAIN");
        Get.offAllNamed(AppRoutes.main);
      } else {
        print("Not logged in, navigating to LOGIN");
        Get.offAllNamed(AppRoutes.login);
      }
    } catch (e) {
      print("Error in SplashController: $e");
      // Jika error, arahkan ke login
      Get.offAllNamed(AppRoutes.login);
    }
  }
}