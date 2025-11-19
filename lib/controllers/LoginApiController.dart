import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/models/loginModel.dart';
import 'package:pas_mobile_11pplg2_27/network/apiService.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginApiController extends GetxController {
  var isLoading = false.obs;
  var message = ''.obs;
  var userName = ''.obs;
  var userEmail = ''.obs;
  var userPhoto = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadUserDataFromPrefs(); // Ini tidak akan error lagi karena fungsinya ada di bawah
  }

  // ================================
  // LOGIN API (SUDAH DIPERBAIKI)
  // ================================
  Future<void> loginWithApi(String username, String password) async {
    // Validasi input
    if (username.isEmpty || password.isEmpty) {
      Get.snackbar(
        "Error",
        "Username dan password tidak boleh kosong",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      // 1. Mulai Loading
      isLoading.value = true;

      print("Attempting login for: $username");
      
      // 2. Panggil API
      LoginModel response = await ApiService.login(username, password);

      // 3. Matikan loading SEBELUM update UI agar tidak crash
      isLoading.value = false; 

      print("Login response: ${response.status}, ${response.message}");

      if (response.status) {
        // === LOGIN BERHASIL ===
        final prefs = await SharedPreferences.getInstance();
        
        await prefs.setBool("isLoggedIn", true);
        await prefs.setString("loginType", "api");
        await prefs.setString("token", response.token ?? "");
        await prefs.setString("name", username);

        userName.value = username;
        userEmail.value = "";
        userPhoto.value = "";

        message.value = "Login berhasil!";
        
        Get.snackbar(
          "Berhasil",
          "Selamat datang $username",
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
        );

        // Navigate ke main page
        Get.offAllNamed('/main');

      } else {
        // === LOGIN GAGAL (Password Salah) ===
        message.value = "Login gagal: ${response.message}";

        Get.snackbar(
          "Login Gagal",
          response.message == "invalid password"
              ? "Password salah!"
              : response.message,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: const Duration(seconds: 3),
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      // === ERROR KONEKSI/LAINNYA ===
      isLoading.value = false; 
      
      print("Login error: $e");
      message.value = "Error: $e";

      Get.snackbar(
        "Error",
        "Terjadi kesalahan: ${e.toString()}",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: const Duration(seconds: 3),
        snackPosition: SnackPosition.BOTTOM,
      );
    } 
  }

  // ================================
  // LOGOUT
  // ================================
  Future<void> signOut() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.remove("isLoggedIn");
      await prefs.remove("loginType");
      await prefs.remove("token");
      await prefs.remove("name");
      await prefs.remove("email");
      await prefs.remove("photo");

      userName.value = "";
      userEmail.value = "";
      userPhoto.value = "";

      Get.offAllNamed('/login');
      
      Get.snackbar(
        "Logout",
        "Berhasil logout",
        backgroundColor: Colors.blue,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
    } catch (e) {
      print("Logout error: $e");
    }
  }

  // ================================
  // CHECK LOGIN STATUS
  // ================================
  Future<void> checkLoginStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

      if (isLoggedIn) {
        await loadUserDataFromPrefs();
        Get.offAllNamed('/main');
      } else {
        Get.offAllNamed('/login');
      }
    } catch (e) {
      print("Check login error: $e");
      Get.offAllNamed('/login');
    }
  }

  // ================================
  // NAVIGATE TO SIGNUP
  // ================================
  Future<void> SignUp() async {
    Get.toNamed('/register');
  }

  // ================================
  // LOAD USER DATA (Fungsi yang tadi hilang)
  // ================================
  Future<void> loadUserDataFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      userName.value = prefs.getString("name") ?? "";
      userEmail.value = prefs.getString("email") ?? "";
      userPhoto.value = prefs.getString("photo") ?? "";
    } catch (e) {
      print("Load user data error: $e");
    }
  }
}