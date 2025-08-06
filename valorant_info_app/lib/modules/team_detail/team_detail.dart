import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:valorant_info_app/modules/team_detail/team_detail_controller.dart';

class TeamDetailPage extends StatelessWidget {
  const TeamDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the controller with dependency injection
    final TeamDetailController controller = Get.find<TeamDetailController>();

    return Scaffold(
      appBar: AppBar(
        title: Obx(
          () => Text(controller.team.value?.name ?? 'Takım Detayları'),
        ),
        backgroundColor: Colors.red.shade900,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Obx(() {
        if (controller.team.value == null) {
          return const Center(child: Text('Takım bilgisi bulunamadı'));
        }

        final team = controller.team.value!;
        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Takım logosu
              Center(
                child: CircleAvatar(
                  radius: 70,
                  backgroundColor: Colors.grey.shade300,
                  child: team.img != null
                      ? ClipOval(
                          child: Image.network(
                            team.img!,
                            fit: BoxFit.cover,
                            width: 130,
                            height: 130,
                          ),
                        )
                      : Text(
                          team.name != null && team.name!.isNotEmpty
                              ? team.name!.substring(0, 1)
                              : '?',
                          style: const TextStyle(
                            fontSize: 50,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 24),

              // Takım adı
              Text(
                team.name ?? 'İsimsiz Takım',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              // Takım ülkesi
              if (team.country != null && team.country!.isNotEmpty)
                Chip(
                  label: Text(team.country!),
                  backgroundColor: Colors.grey.shade200,
                ),

              const SizedBox(height: 32),

              // Takım bilgileri
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Takım Bilgileri',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              const Divider(),
              const SizedBox(height: 16),

              // ID
              ListTile(
                leading: const Icon(Icons.numbers),
                title: const Text('Takım ID'),
                subtitle: Text(team.id?.toString() ?? 'Bilinmiyor'),
              ),

              // Ülke
              if (team.country != null && team.country!.isNotEmpty)
                ListTile(
                  leading: const Icon(Icons.public),
                  title: const Text('Ülke'),
                  subtitle: Text(team.country!),
                ),

              const SizedBox(height: 32),

              // Butonlar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  if (team.url != null && team.url!.isNotEmpty) ...[
                    ElevatedButton.icon(
                      onPressed: controller.openWebsite,
                      icon: const Icon(Icons.public),
                      label: const Text('Web Sitesi'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade800,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ),
        );
      }),
    );
  }
}
