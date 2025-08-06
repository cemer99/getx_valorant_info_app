class AppUrl {
  static final AppUrl instance = AppUrl._internal();

  factory AppUrl() {
    return instance;
  }

  AppUrl._internal();

  // API URL bilgileri
  final String baseUrl = 'https://valorant-esports1.p.rapidapi.com';

  // Timeout değerleri (ms)
  final int connectionTimeout = 30000;
  final int receiveTimeout = 30000;

  // API Endpoints
  static const String teams = '/teams';
  static const String teamDetails =
      '/teams/'; // /teams/{id} şeklinde kullanılacak
  static const String matches = '/matches';
  static const String tournaments = '/tournaments';
}
