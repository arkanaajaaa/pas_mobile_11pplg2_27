import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/models/registerModel.dart';
import 'package:pas_mobile_11pplg2_27/network/registerService.dart';

class RegisterController extends GetxController {
  var isLoading = false.obs;

  final fullNameC = TextEditingController();
  final nameC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();
  final confirmPassC = TextEditingController();

  Future<void> register() async {
    final full = fullNameC.text.trim();
    final username = nameC.text.trim();
    final email = emailC.text.trim();
    final pass = passC.text;
    final confirm = confirmPassC.text;

    print("REGISTER - FULL: $full | USERNAME: $username | EMAIL: $email");

    // Validasi input kosong
    if (full.isEmpty ||
        username.isEmpty ||
        email.isEmpty ||
        pass.isEmpty ||
        confirm.isEmpty) {
      Get.snackbar(
        "Error",
        "Semua field harus diisi",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Validasi email format
    if (!GetUtils.isEmail(email)) {
      Get.snackbar(
        "Error",
        "Format email tidak valid",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Validasi password match
    if (pass != confirm) {
      Get.snackbar(
        "Error",
        "Password tidak sama",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Validasi panjang password
    if (pass.length < 6) {
      Get.snackbar(
        "Error",
        "Password minimal 6 karakter",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      isLoading.value = true;

      print("Sending register request...");

      Registermodel res = await ApiService.register(
        full,
        username,
        email,
        pass,
      );

      print("Register response: ${res.status}, ${res.message}");

      if (res.status) {
        // REGISTER BERHASIL
        Get.snackbar(
          "Berhasil",
          res.message,
          backgroundColor: Colors.green,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 2),
        );

        // Clear form
        fullNameC.clear();
        nameC.clear();
        emailC.clear();
        passC.clear();
        confirmPassC.clear();

        // Navigate ke login setelah 1 detik
        await Future.delayed(const Duration(seconds: 1));
        Get.offAllNamed('/login');
      } else {
        // REGISTER GAGAL
        Get.snackbar(
          "Gagal",
          res.message,
          backgroundColor: Colors.red,
          colorText: Colors.white,
          snackPosition: SnackPosition.BOTTOM,
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      print("Register error: $e");

      Get.snackbar(
        "Error",
        "Terjadi kesalahan: ${e.toString()}",
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 3),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    fullNameC.dispose();
    nameC.dispose();
    emailC.dispose();
    passC.dispose();
    confirmPassC.dispose();
    super.onClose();
  }
}
