// To parse this JSON data, do
//
//     final logInModel = logInModelFromJson(jsonString);

import 'dart:convert';

class LogInModel {
  final String? username;
  final String? password;

  LogInModel({
    this.username,
    this.password,
  });

  factory LogInModel.fromRawJson(String str) => LogInModel.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory LogInModel.fromJson(Map<String, dynamic> json) => LogInModel(
    username: json["username"],
    password: json["password"],
  );

  Map<String, dynamic> toJson() => {
    "username": username,
    "password": password,
  };
}
