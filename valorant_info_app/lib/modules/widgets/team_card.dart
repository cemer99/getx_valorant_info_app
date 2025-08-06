import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:valorant_info_app/data/models/auth/resp/team_resp_model.dart';
import 'package:valorant_info_app/modules/team/team_controller.dart';

class TeamCard extends StatelessWidget {
  final Team team;

  const TeamCard({super.key, required this.team});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey.shade200,
      margin: const EdgeInsets.all(6.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: Colors.grey.shade300,
              child: team.img != null
                  ? ClipOval(
                      child: Image.network(
                        team.img!,
                        fit: BoxFit.cover,
                        width: 70,
                        height: 70,
                      ),
                    )
                  : Text(
                      team.name != null && team.name!.isNotEmpty
                          ? team.name!.substring(0, 1)
                          : '?',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
            ),
            const SizedBox(height: 12),
            Text(
              team.name ?? '',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              team.country ?? '',
              style: TextStyle(fontSize: 14, color: Colors.grey.shade700),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 30,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Takım controller'ı al
                  final TeamController teamController =
                      Get.find<TeamController>();

                  // Seçilen takımı ayarla
                  teamController.selectTeam(team);

                  // Takım detay sayfasına git
                  teamController.goToTeamDetail();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade800,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Detaylar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
