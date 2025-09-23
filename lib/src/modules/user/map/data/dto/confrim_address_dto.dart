// To parse this JSON data, do
//
//     final confrimAddressModel = confrimAddressModelFromJson(jsonString);

import 'dart:convert';

ConfrimAddressModel confrimAddressModelFromJson(String str) =>
    ConfrimAddressModel.fromJson(json.decode(str));

String confrimAddressModelToJson(ConfrimAddressModel data) =>
    json.encode(data.toJson());

class ConfrimAddressModel {
  bool? success;
  String? message;
  Data? data;

  ConfrimAddressModel({
    this.success,
    this.message,
    this.data,
  });

  factory ConfrimAddressModel.fromJson(Map<String, dynamic> json) =>
      ConfrimAddressModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  int? id;
  String? label;
  Position? position;
  String? nearestLandmark;
  String? address;
  int? userId;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.label,
    this.position,
    this.nearestLandmark,
    this.address,
    this.userId,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["id"],
        label: json["label"],
        position: json["position"] == null
            ? null
            : Position.fromJson(json["position"]),
        nearestLandmark: json["nearest_landmark"],
        address: json["address"],
        userId: json["user_id"],
        createdAt: json["created_at"] == null
            ? null
            : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null
            ? null
            : DateTime.parse(json["updated_at"]),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "label": label,
        "position": position?.toJson(),
        "nearest_landmark": nearestLandmark,
        "address": address,
        "user_id": userId,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
      };
}

class Position {
  double? lat;
  double? long;

  Position({
    this.lat,
    this.long,
  });

  factory Position.fromJson(Map<String, dynamic> json) => Position(
        lat: json["lat"]?.toDouble(),
        long: json["long"]?.toDouble(),
      );

  Map<String, dynamic> toJson() => {
        "lat": lat,
        "long": long,
      };
}
