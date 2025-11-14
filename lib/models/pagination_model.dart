// To parse this JSON data, do
//
//     final paginationModel = paginationModelFromJson(jsonString);

import 'dart:convert';

List<PaginationModel> paginationModelFromJson(String str) =>
    List<PaginationModel>.from(json.decode(str).map((x) => PaginationModel.fromJson(x)));

String paginationModelToJson(List<PaginationModel> data) =>
    json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class PaginationModel {
  int? userId;
  int? id;
  String? title;
  String? body;

  PaginationModel({
    this.userId,
    this.id,
    this.title,
    this.body,
  });

  factory PaginationModel.fromJson(Map<String, dynamic> json) => PaginationModel(
        userId: json["userId"],
        id: json["id"],
        title: json["title"],
        body: json["body"],
      );

  Map<String, dynamic> toJson() => {
        "userId": userId,
        "id": id,
        "title": title,
        "body": body,
      };
}
