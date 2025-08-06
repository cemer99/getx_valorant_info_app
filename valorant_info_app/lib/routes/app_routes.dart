import 'package:get/get.dart';
import 'package:valorant_info_app/modules/home/home_binding.dart';
import 'package:valorant_info_app/modules/home/home_page.dart';
import 'package:valorant_info_app/modules/team/team_binding.dart';
import 'package:valorant_info_app/modules/team/team_page.dart';
import 'package:valorant_info_app/modules/team/team_web_view.dart';
import 'package:valorant_info_app/modules/team_detail/team_detail.dart';
import 'package:valorant_info_app/modules/team_detail/team_detail_binding.dart';

class AppRoutes {
  static final routes = [
    GetPage(name: '/home', page: () => HomePage(), binding: HomeBinding()),
    GetPage(name: '/teams', page: () => TeamsPage(), binding: TeamBinding()),
    GetPage(
      name: '/team-web-view',
      page: () => TeamWebView(
        url: Get.arguments['url'],
        teamName: Get.arguments['teamName'],
      ),
      binding: TeamBinding(),
    ),
    GetPage(
      name: '/team-detail',
      page: () => TeamDetailPage(),
      binding: TeamDetailBinding(),
    ),
  ];
}
