// To parse this JSON data, do
//
//     final getAddressListModel = getAddressListModelFromJson(jsonString);

import 'dart:convert';

GetAddressListModel getAddressListModelFromJson(String str) => GetAddressListModel.fromJson(json.decode(str));

String getAddressListModelToJson(GetAddressListModel data) => json.encode(data.toJson());

class GetAddressListModel {
    bool? success;
    String? message;
    List<Datum>? data;

    GetAddressListModel({
        this.success,
        this.message,
        this.data,
    });

    factory GetAddressListModel.fromJson(Map<String, dynamic> json) => GetAddressListModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    };
}
class Datum {
  int? id;
  String? label;
  Position? position;
  String? nearestLandmark;
  String? address;

  Datum({
    this.id,
    this.label,
    this.position,
    this.nearestLandmark,
    this.address,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        label: json["label"],
        position: json["position"] == null ? null : Position.fromJson(json["position"]),
        nearestLandmark: json["nearest_landmark"],
        address: json["address"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "label": label,
        "position": position?.toJson(),
        "nearest_landmark": nearestLandmark,
        "address": address,
      };

  // Override == and hashCode to compare only based on address
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Datum && runtimeType == other.runtimeType && address == other.address;

  @override
  int get hashCode => address.hashCode;
}

class Position {
    String? lat;
    String? long;

    Position({
        this.lat,
        this.long,
    });

    factory Position.fromJson(Map<String, dynamic> json) => Position(
        lat: json["lat"],
        long: json["long"],
    );

    Map<String, dynamic> toJson() => {
        "lat": lat,
        "long": long,
    };
}
