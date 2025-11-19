import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/SplashController.dart';

class SplashBinding extends Bindings {  
  @override  
  void dependencies() {  
    Get.lazyPut<Splashcontroller>(() => Splashcontroller());  
  }  
}