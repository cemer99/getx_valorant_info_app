import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:valorant_info_app/modules/main_screen.dart';
import 'package:valorant_info_app/modules/team/team_controller.dart';
import 'package:valorant_info_app/routes/app_routes.dart';
import 'package:valorant_info_app/routes/route_controller.dart';

void main() {
  // RouteController'ı uygulama başlangıcında initialize et
  Get.put(RouteController());
  Get.put(TeamController()); // AppRoutes'u da initialize et
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Valorant Info App',
      theme: ThemeData(
        primaryColor: Colors.red.shade800,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red.shade800,
          primary: Colors.red.shade800,
        ),
      ),
      home: const MainScreen(), // Ana ekran
      getPages: AppRoutes.routes,
    );
  }
}
