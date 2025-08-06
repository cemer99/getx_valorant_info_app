class TeamsReqModel {
  final String apiKey;

  TeamsReqModel({required this.apiKey});

  Map<String, String> toHeaders() => {
    'x-rapidapi-key': apiKey,
    'x-rapidapi-host': 'valorant-esports1.p.rapidapi.com',
  };
}
