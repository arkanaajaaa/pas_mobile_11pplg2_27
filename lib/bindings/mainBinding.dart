import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/MainController.dart';
import 'package:pas_mobile_11pplg2_27/controllers/TvshowController.dart';
import 'package:pas_mobile_11pplg2_27/controllers/HomeController.dart';

class Mainbinding extends Bindings {  
  @override  
  void dependencies() {  
    Get.lazyPut<MainPageController>(() => MainPageController());
    Get.lazyPut<Tvshowcontroller>(() => Tvshowcontroller());
    Get.lazyPut<HomeController>(() => HomeController());
  }  
}