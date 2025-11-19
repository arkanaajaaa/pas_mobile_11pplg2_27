import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/RegisterApiController.dart';

class Registerapibinding extends Bindings {  
  @override  
  void dependencies() {  
    Get.lazyPut<RegisterController>(() => RegisterController());  
  }  
}