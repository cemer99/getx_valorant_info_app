import 'dart:convert';

TeamsRespModel teamsRespModelFromJson(String str) =>
    TeamsRespModel.fromJson(json.decode(str));

String teamsRespModelToJson(TeamsRespModel data) => json.encode(data.toJson());

class TeamsRespModel {
  final String? status;
  final String? region;
  final int? size;
  final Pagination? pagination;
  final List<Team>? data;

  TeamsRespModel({
    this.status,
    this.region,
    this.size,
    this.pagination,
    this.data,
  });

  factory TeamsRespModel.fromJson(Map<String, dynamic> json) => TeamsRespModel(
    status: json["status"],
    region: json["region"],
    size: json["size"],
    pagination: json["pagination"] != null
        ? Pagination.fromJson(json["pagination"])
        : null,
    data: json["data"] == null
        ? []
        : List<Team>.from(json["data"].map((x) => Team.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "region": region,
    "size": size,
    "pagination": pagination?.toJson(),
    "data": data?.map((x) => x.toJson()).toList(),
  };
}

class Pagination {
  final int? page;
  final int? limit;
  final int? totalElements;
  final int? totalPages;
  final bool? hasNextPage;

  Pagination({
    this.page,
    this.limit,
    this.totalElements,
    this.totalPages,
    this.hasNextPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) => Pagination(
    page: json["page"],
    limit: json["limit"],
    totalElements: json["totalElements"],
    totalPages: json["totalPages"],
    hasNextPage: json["hasNextPage"],
  );

  Map<String, dynamic> toJson() => {
    "page": page,
    "limit": limit,
    "totalElements": totalElements,
    "totalPages": totalPages,
    "hasNextPage": hasNextPage,
  };
}

class Team {
  final String? id;
  final String? url;
  final String? name;
  final String? img;
  final String? country;

  Team({this.id, this.url, this.name, this.img, this.country});

  factory Team.fromJson(Map<String, dynamic> json) => Team(
    id: json["id"],
    url: json["url"],
    name: json["name"],
    img: json["img"],
    country: json["country"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "url": url,
    "name": name,
    "img": img,
    "country": country,
  };
}
