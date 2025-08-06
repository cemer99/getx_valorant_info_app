import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:valorant_info_app/data/models/auth/req/team_req_model.dart';
import 'package:valorant_info_app/data/models/auth/resp/team_detail_resp_model.dart';
import 'package:valorant_info_app/data/models/auth/resp/team_resp_model.dart';
import 'package:url_launcher/url_launcher.dart';

class TeamDetailController extends GetxController {
  final Rxn<Team> team = Rxn<Team>();
  var isLoading = true.obs;
  var teamInfo = Rxn<TeamInfo>();
  var players = <Player>[].obs;
  var staff = <Staff>[].obs;
  var events = <Event>[].obs;
  final hasError = false.obs;
  final errorMessage = ''.obs;

  // API anahtarı ile başlıkları oluştur
  final headers = TeamsReqModel(apiKey: 'API_KEY_HERE').toHeaders();

  @override
  void onInit() {
    super.onInit();

    // Get arguments from the navigation
    if (Get.arguments != null && Get.arguments['team'] != null) {
      team.value = Get.arguments['team'] as Team;
      fetchTeamDetails();
    }
  }

  // Takım detaylarını getir
  void fetchTeamDetails() async {
    if (team.value == null || team.value!.id == null) {
      hasError.value = true;
      errorMessage.value = 'Takım ID bulunamadı';
      isLoading.value = false;
      return;
    }

    try {
      isLoading.value = true;
      hasError.value = false;

      final response = await http.get(
        Uri.parse(
          'https://valorant-esports1.p.rapidapi.com/v1/teams/${team.value!.id}',
        ),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final teamResponse = TeamResponse.fromJson(
          Map<String, dynamic>.from(jsonDecode(response.body)),
        );

        teamInfo.value = teamResponse.data.info;
        players.value = teamResponse.data.players;
        staff.value = teamResponse.data.staff;
        events.value = teamResponse.data.events;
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
      isLoading.value = false;
    }
  }

  // Open website in WebView
  void openWebsite() {
    if (team.value != null &&
        team.value!.url != null &&
        team.value!.url!.isNotEmpty) {
      Get.toNamed(
        '/team-web-view',
        arguments: {
          'url': team.value!.url!,
          'teamName': team.value!.name ?? 'Takım Detayları',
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

  // Open website in external browser
  Future<void> openInBrowser() async {
    if (team.value != null &&
        team.value!.url != null &&
        team.value!.url!.isNotEmpty) {
      try {
        String url = team.value!.url!;
        if (!url.startsWith('http://') && !url.startsWith('https://')) {
          url = 'https://$url';
        }

        final Uri uri = Uri.parse(url);
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } catch (e) {
        Get.snackbar(
          'Hata',
          'URL açılırken hata oluştu: $e',
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } else {
      Get.snackbar(
        'Hata',
        'Takım URL bilgisi bulunamadı',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
