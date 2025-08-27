
import 'dart:convert';

class RecentModel {
  final String? recent;

  RecentModel({
    this.recent,
  });

  factory RecentModel.fromRawJson(String str) => RecentModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory RecentModel.fromJson(Map<String, dynamic> json) => RecentModel(
    recent: json["recent"],
  );

  Map<String, dynamic> toJson() => {
    "recent": recent,
  };
}
