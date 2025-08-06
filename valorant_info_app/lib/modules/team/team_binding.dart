import 'package:get/get.dart';
import 'package:valorant_info_app/modules/home/home_controller.dart';
import 'package:valorant_info_app/modules/team/team_controller.dart';
import 'package:valorant_info_app/routes/route_controller.dart';

class TeamBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<TeamController>(() => TeamController());
    Get.lazyPut<RouteController>(() => RouteController());
  }
}
