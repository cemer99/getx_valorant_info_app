import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:valorant_info_app/modules/home/home_page.dart';
import 'package:valorant_info_app/modules/team/team_controller.dart';
import 'package:valorant_info_app/modules/team/team_page.dart';
import 'package:valorant_info_app/routes/route_controller.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // RouteController'ı GetX dependency injection ile alalım
    final RouteController routeController = Get.find<RouteController>();

    // TeamController'ı başlangıçta initialize et
    // permanent: true ile uygulamanın tüm yaşam döngüsü boyunca saklanmasını sağlıyoruz
    Get.put(TeamController(), permanent: true);

    // Sayfa içeriklerini tanımlayalım
    final List<Widget> pages = [
      // Ana sayfa (index 0)
      HomePage(),

      // Takımlar sayfası (index 1)
      const TeamsPage(),
    ];

    return Scaffold(
      // İçerik, seçili index'e göre değişecek
      body: Obx(() => pages[routeController.selectedIndex.value]),

      // Navigation bar sabit kalacak
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          items: const <BottomNavigationBarItem>[
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Ana Sayfa'),
            BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Takımlar'),
          ],
          currentIndex: routeController.selectedIndex.value,
          selectedItemColor: Colors.red.shade800,
          onTap: (index) {
            // Sadece index değişimi yap, sayfa geçişi yok
            routeController.selectedIndex.value = index;
          },
        ),
      ),
    );
  }
}
