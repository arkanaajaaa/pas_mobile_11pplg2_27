import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeController extends GetxController {
  var userEmail = "".obs;

  @override
  void onInit() {
    loadUserData();
    super.onInit();
  }

  // Ambil email dari SharedPreferences
  Future<void> loadUserData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    userEmail.value = prefs.getString("email") ?? "User";
  }

  // Logout
  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    // Show snackbar BEFORE navigation to avoid context issues
    

    // Navigate after a short delay to ensure snackbar is shown
    await Future.delayed(const Duration(milliseconds: 500));
    Get.offAllNamed("/login");
  }
}
