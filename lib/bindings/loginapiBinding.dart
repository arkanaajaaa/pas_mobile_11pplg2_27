import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/LoginApiController.dart';

class Loginapibinding extends Bindings {  
  @override  
  void dependencies() {  
    Get.lazyPut<LoginApiController>(() => LoginApiController());  
  }  
}