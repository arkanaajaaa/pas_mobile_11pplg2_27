import 'dart:convert';

List<TvshowModel> tvshowModelFromJson(String str) => 
    List<TvshowModel>.from(json.decode(str).map((x) => TvshowModel.fromJson(x)));

String tvshowModelToJson(List<TvshowModel> data) => 
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class TvshowModel {
  int id;
  String url;
  String name;
  String type;
  String language;
  List<String> genres;
  String status;
  int? runtime;
  int averageRuntime;
  DateTime? premiered;
  DateTime? ended;
  String? officialSite;
  Schedule schedule;
  Rating rating;
  int weight;
  Network? network;
  Network? webChannel;
  ImageData? image;
  String summary;
  int updated;

  TvshowModel({
    required this.id,
    required this.url,
    required this.name,
    required this.type,
    required this.language,
    required this.genres,
    required this.status,
    this.runtime,
    required this.averageRuntime,
    this.premiered,
    this.ended,
    this.officialSite,
    required this.schedule,
    required this.rating,
    required this.weight,
    this.network,
    this.webChannel,
    this.image,
    required this.summary,
    required this.updated,
  });

  factory TvshowModel.fromJson(Map<String, dynamic> json) => TvshowModel(
        id: json["id"],
        url: json["url"],
        name: json["name"],
        type: json["type"] ?? "",
        language: json["language"] ?? "",
        genres: json["genres"] != null 
            ? List<String>.from(json["genres"].map((x) => x))
            : [],
        status: json["status"] ?? "",
        runtime: json["runtime"],
        averageRuntime: json["averageRuntime"] ?? 0,
        premiered: json["premiered"] != null 
            ? DateTime.parse(json["premiered"]) 
            : null,
        ended: json["ended"] != null 
            ? DateTime.parse(json["ended"]) 
            : null,
        officialSite: json["officialSite"],
        schedule: Schedule.fromJson(json["schedule"] ?? {}),
        rating: Rating.fromJson(json["rating"] ?? {}),
        weight: json["weight"] ?? 0,
        network: json["network"] != null 
            ? Network.fromJson(json["network"]) 
            : null,
        webChannel: json["webChannel"] != null 
            ? Network.fromJson(json["webChannel"]) 
            : null,
        image: json["image"] != null 
            ? ImageData.fromJson(json["image"]) 
            : null,
        summary: json["summary"] ?? "",
        updated: json["updated"] ?? 0,
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "url": url,
        "name": name,
        "type": type,
        "language": language,
        "genres": List<dynamic>.from(genres.map((x) => x)),
        "status": status,
        "runtime": runtime,
        "averageRuntime": averageRuntime,
        "premiered": premiered?.toIso8601String(),
        "ended": ended?.toIso8601String(),
        "officialSite": officialSite,
        "schedule": schedule.toJson(),
        "rating": rating.toJson(),
        "weight": weight,
        "network": network?.toJson(),
        "webChannel": webChannel?.toJson(),
        "image": image?.toJson(),
        "summary": summary,
        "updated": updated,
      };
}

class ImageData {
  String medium;
  String original;

  ImageData({
    required this.medium,
    required this.original,
  });

  factory ImageData.fromJson(Map<String, dynamic> json) => ImageData(
        medium: json["medium"] ?? "",
        original: json["original"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "medium": medium,
        "original": original,
      };
}

class Network {
  int id;
  String name;
  String? officialSite;

  Network({
    required this.id,
    required this.name,
    this.officialSite,
  });

  factory Network.fromJson(Map<String, dynamic> json) => Network(
        id: json["id"] ?? 0,
        name: json["name"] ?? "",
        officialSite: json["officialSite"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "officialSite": officialSite,
      };
}

class Rating {
  double? average;

  Rating({
    this.average,
  });

  factory Rating.fromJson(Map<String, dynamic> json) => Rating(
        average: json["average"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "average": average,
      };
}

class Schedule {
  String time;
  List<String> days;

  Schedule({
    required this.time,
    required this.days,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) => Schedule(
        time: json["time"] ?? "",
        days: json["days"] != null 
            ? List<String>.from(json["days"].map((x) => x))
            : [],
      );

  Map<String, dynamic> toJson() => {
        "time": time,
        "days": List<dynamic>.from(days.map((x) => x)),
      };
}