class TeamResponse {
  final String status;
  final TeamData data;

  TeamResponse({required this.status, required this.data});

  factory TeamResponse.fromJson(Map<String, dynamic> json) {
    return TeamResponse(
      status: json['status'],
      data: TeamData.fromJson(json['data']),
    );
  }
}

class TeamData {
  final TeamInfo info;
  final List<Player> players;
  final List<Staff> staff;
  final List<Player> inactive;
  final List<Event> events;

  TeamData({
    required this.info,
    required this.players,
    required this.staff,
    required this.inactive,
    required this.events,
  });

  factory TeamData.fromJson(Map<String, dynamic> json) {
    return TeamData(
      info: TeamInfo.fromJson(json['info']),
      players: List<Player>.from(
        json['players'].map((x) => Player.fromJson(x)),
      ),
      staff: List<Staff>.from(json['staff'].map((x) => Staff.fromJson(x))),
      inactive: List<Player>.from(
        json['inactive'].map((x) => Player.fromJson(x)),
      ),
      events: List<Event>.from(json['events'].map((x) => Event.fromJson(x))),
    );
  }
}

class TeamInfo {
  final String name;
  final String tag;
  final String logo;

  TeamInfo({required this.name, required this.tag, required this.logo});

  factory TeamInfo.fromJson(Map<String, dynamic> json) {
    return TeamInfo(name: json['name'], tag: json['tag'], logo: json['logo']);
  }
}

class Player {
  final String id;
  final String url;
  final String user;
  final String name;
  final String img;
  final String country;

  Player({
    required this.id,
    required this.url,
    required this.user,
    required this.name,
    required this.img,
    required this.country,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: json['id'],
      url: json['url'],
      user: json['user'],
      name: json['name'],
      img: json['img'],
      country: json['country'],
    );
  }
}

class Staff {
  final String id;
  final String url;
  final String user;
  final String name;
  final String tag;
  final String img;
  final String country;

  Staff({
    required this.id,
    required this.url,
    required this.user,
    required this.name,
    required this.tag,
    required this.img,
    required this.country,
  });

  factory Staff.fromJson(Map<String, dynamic> json) {
    return Staff(
      id: json['id'],
      url: json['url'],
      user: json['user'],
      name: json['name'],
      tag: json['tag'],
      img: json['img'],
      country: json['country'],
    );
  }
}

class Event {
  final String id;
  final String url;
  final String name;
  final List<String> results;
  final String year;

  Event({
    required this.id,
    required this.url,
    required this.name,
    required this.results,
    required this.year,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      url: json['url'],
      name: json['name'],
      results: List<String>.from(json['results']),
      year: json['year'],
    );
  }
}
