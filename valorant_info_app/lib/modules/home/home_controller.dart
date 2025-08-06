import 'package:get/get.dart';
import 'package:valorant_info_app/routes/route_controller.dart';

class HomeController extends GetxController {
  // Bu controller artık sadece ana sayfa fonksiyonları için kullanılacak
  // Sayfa geçişleri için RouteController kullanılacak

  void navigateToTeams() {
    // Takımlar sayfasına git (index 1)
    Get.find<RouteController>().selectedIndex.value = 1;
  }
}
