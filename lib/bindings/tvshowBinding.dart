import 'package:get/get.dart';
import 'package:pas_mobile_11pplg2_27/controllers/TvshowController.dart';

class Tvshowbinding extends Bindings {  
  @override  
  void dependencies() {  
    Get.lazyPut<Tvshowcontroller>(() => Tvshowcontroller());  
  }  
}