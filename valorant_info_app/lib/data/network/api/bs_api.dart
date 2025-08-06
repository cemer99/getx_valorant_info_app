import 'package:dio/dio.dart';
import 'package:valorant_info_app/data/models/auth/req/team_req_model.dart';
import 'package:valorant_info_app/data/models/auth/resp/team_resp_model.dart';
import 'package:valorant_info_app/data/network/api/api_service.dart';
import 'package:valorant_info_app/shared/constants/app_url.dart';

class BsApi {
  final ApiService _apiService = ApiService();

  // Valorant API headers oluştur
  final Map<String, dynamic> _headers = TeamsReqModel(
    apiKey: 'API_KEY_HERE',
  ).toHeaders();

  // Tüm takımları getir
  Future<List<Team>> getAllTeams() async {
    try {
      final Response response = await _apiService.get(
        AppUrl.teams,
        options: Options(headers: _headers),
      );

      if (response.statusCode == 200) {
        final teamsRespModel = TeamsRespModel.fromJson(response.data);
        return teamsRespModel.data ?? [];
      } else {
        throw Exception('Failed to load teams: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching teams: $e');
    }
  }

  // Takım ID'sine göre takım detaylarını getir
  Future<Team?> getTeamById(String teamId) async {
    try {
      final Response response = await _apiService.get(
        '${AppUrl.teamDetails}$teamId',
        options: Options(headers: _headers),
      );

      if (response.statusCode == 200) {
        final teamsRespModel = TeamsRespModel.fromJson(response.data);
        return teamsRespModel.data?.isNotEmpty == true
            ? teamsRespModel.data![0]
            : null;
      } else {
        throw Exception('Failed to load team details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error fetching team details: $e');
    }
  }

  // İsme göre takım ara
  Future<List<Team>> searchTeamsByName(String name) async {
    try {
      final Response response = await _apiService.get(
        AppUrl.teams,
        queryParameters: {'name': name},
        options: Options(headers: _headers),
      );

      if (response.statusCode == 200) {
        final teamsRespModel = TeamsRespModel.fromJson(response.data);
        return teamsRespModel.data ?? [];
      } else {
        throw Exception('Failed to search teams: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error searching teams: $e');
    }
  }
}
