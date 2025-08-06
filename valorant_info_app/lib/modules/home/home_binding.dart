import 'package:get/get.dart';
import 'package:valorant_info_app/modules/home/home_controller.dart';
import 'package:valorant_info_app/routes/route_controller.dart';

class HomeBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());

    Get.lazyPut<RouteController>(() => RouteController());
  }
}
