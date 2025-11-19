import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/LoginApiController.dart';
import 'package:pas_mobile_11pplg2_27/routes/routes.dart';
import 'package:pas_mobile_11pplg2_27/routes/pages.dart';

void main() async {
  // Pastikan Flutter sudah diinisialisasi
  WidgetsFlutterBinding.ensureInitialized();

  // Daftarkan LoginApiController secara global
  Get.put(LoginApiController(), permanent: true);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ArkStream',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.splash,
      getPages: AppPages.routes,
    );
  }
}