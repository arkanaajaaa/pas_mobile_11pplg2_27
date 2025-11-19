import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/bindings/homeBinding.dart';
import 'package:pas_mobile_11pplg2_27/bindings/loginapiBinding.dart';
import 'package:pas_mobile_11pplg2_27/bindings/mainBinding.dart';
import 'package:pas_mobile_11pplg2_27/bindings/registerapiBinding.dart';
import 'package:pas_mobile_11pplg2_27/bindings/splashscreenBinding.dart';
import 'package:pas_mobile_11pplg2_27/pages/homePage.dart';
import 'package:pas_mobile_11pplg2_27/pages/loginApiPage.dart';
import 'package:pas_mobile_11pplg2_27/pages/mainPage.dart';
import 'package:pas_mobile_11pplg2_27/pages/registerApiPage.dart';
import 'package:pas_mobile_11pplg2_27/pages/splashscreenPage.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: '/login',
      page: () => LoginApiPage(),
      binding: Loginapibinding(),
    ),
    GetPage(
      name: '/splash',
      page: () => SplashScreen(),
      binding: SplashBinding(),
    ),
    GetPage(
    name: '/main', 
    page: () => MainMenuPage(), 
    binding: Mainbinding()
    ),
    GetPage(
      name: '/register',
      page: () => RegisterApiPage(),
      binding: Registerapibinding(),
    ),
    GetPage(
      name: '/home',
      page: () => HomePage (),
      binding: Homebinding(),
    )
  ];
}
