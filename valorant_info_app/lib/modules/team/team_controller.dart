import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:valorant_info_app/data/models/auth/req/team_req_model.dart';
import 'package:valorant_info_app/data/models/auth/resp/team_resp_model.dart';

class TeamController extends GetxController {
  final teams = <Team>[].obs;
  final isLoading = false.obs;
  final hasError = false.obs;
  final errorMessage = ''.obs;

  final headers = TeamsReqModel(
    apiKey: 'API_KEY_HERE', // Buraya kendi API anahtarınızı ekleyin
  ).toHeaders();

  // Seçilen takım
  final selectedTeam = Rxn<Team>();

  // Takım detay sayfasına yönlendirme
  void goToTeamDetail() {
    if (selectedTeam.value != null) {
      Get.toNamed('/team-detail', arguments: {'team': selectedTeam.value});
    } else {
      Get.snackbar(
        'Hata',
        'Takım bilgisi bulunamadı',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  Future<void> goToWebSite() async {
    if (selectedTeam.value != null &&
        selectedTeam.value!.url != null &&
        selectedTeam.value!.url!.isNotEmpty) {
      // WebView sayfasına geçiş yap
      Get.toNamed(
        '/team-web-view',
        arguments: {
          'url': selectedTeam.value!.url!,
          'teamName': selectedTeam.value!.name ?? 'Takım Detayları',
        },
      );
    } else {
      Get.snackbar(
        'Hata',
        'Takım URL bilgisi bulunamadı',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Takım seçme metodu
  void selectTeam(Team team) {
    selectedTeam.value = team;
  }

  @override
  void onInit() {
    super.onInit();
    fetchTeams();
  }

  void fetchTeams() async {
    try {
      isLoading.value = true; // Yükleme başladı
      hasError.value = false; // Hata durumunu sıfırla

      final response = await http.get(
        Uri.parse('https://valorant-esports1.p.rapidapi.com/v1/teams'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final teamsRespModel = teamsRespModelFromJson(response.body);
        teams.value = teamsRespModel.data ?? [];
      } else {
        hasError.value = true;
        errorMessage.value = 'Sunucu hatası: ${response.statusCode}';
        print('Error: ${response.statusCode}');
        print(response.body);
      }
    } catch (e) {
      hasError.value = true;
      errorMessage.value = 'Bir hata oluştu: $e';
      print('Exception: $e');
    } finally {
      isLoading.value = false; // Yükleme bitti
    }
  }
}
