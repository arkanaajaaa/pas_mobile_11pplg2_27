import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/MainController.dart';

class Mainbinding extends Bindings {  
  @override  
  void dependencies() {  
    Get.lazyPut<MainPageController>(() => MainPageController());  
  }  
}