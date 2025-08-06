import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:valorant_info_app/modules/team/team_controller.dart';
import 'package:valorant_info_app/modules/widgets/team_card.dart';
import 'package:valorant_info_app/modules/widgets/team_header.dart';

class TeamsPage extends StatelessWidget {
  const TeamsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // TeamController'ı GetX dependency injection ile alalım
    final TeamController teamController = Get.find<TeamController>();

    // Takımları filtrelemek için kullanılacak RxString
    final RxString searchQuery = ''.obs;

    return Scaffold(
      body: Column(
        children: [
          // Custom başlık widget'ı
          TeamHeader(
            title: 'Valorant Takımları',
            subtitle: 'Dünya çapında en iyi takımlar',
            showSearchBar: true,
            onSearch: (query) {
              searchQuery.value = query;
            },
          ),

          // Takımlar listesi
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Obx(() {
                if (teamController.isLoading.value) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.red),
                  );
                }

                if (teamController.hasError.value) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          color: Colors.red,
                          size: 48,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          teamController.errorMessage.value,
                          style: const TextStyle(fontSize: 16),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () => teamController.fetchTeams(),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red.shade800,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Tekrar Dene'),
                        ),
                      ],
                    ),
                  );
                }

                if (teamController.teams.isEmpty) {
                  return const Center(
                    child: Text(
                      'Takım bulunamadı',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }

                // Arama sorgusuna göre takımları filtrele
                final filteredTeams = teamController.teams.where((team) {
                  return (team.name ?? '').toLowerCase().contains(
                        searchQuery.value.toLowerCase(),
                      ) ||
                      (team.country ?? '').toLowerCase().contains(
                        searchQuery.value.toLowerCase(),
                      );
                }).toList();

                if (filteredTeams.isEmpty) {
                  return const Center(
                    child: Text(
                      'Arama sonucu bulunamadı',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }

                return GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2, // Her sırada 2 kart
                    childAspectRatio: 0.75, // Kare görünüm için
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  padding: const EdgeInsets.all(10),
                  itemCount: filteredTeams.length,
                  itemBuilder: (context, index) {
                    final team = filteredTeams[index];
                    return TeamCard(team: team);
                  },
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
