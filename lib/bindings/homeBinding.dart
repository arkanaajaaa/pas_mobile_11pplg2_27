import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/HomeController.dart';

class Homebinding extends Bindings {  
  @override  
  void dependencies() {  
    Get.lazyPut<HomeController>(() => HomeController());  

    
  }  
}