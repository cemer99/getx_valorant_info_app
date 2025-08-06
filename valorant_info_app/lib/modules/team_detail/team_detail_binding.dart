import 'package:get/get.dart';
import 'package:valorant_info_app/modules/team_detail/team_detail_controller.dart';

class TeamDetailBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeamDetailController>(() => TeamDetailController());
  }
}
