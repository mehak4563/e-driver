// To parse this JSON data, do
//
//     final confrimAddressEntity = confrimAddressEntityFromJson(jsonString);

import 'dart:convert';

ConfrimAddressEntity confrimAddressEntityFromJson(String str) => ConfrimAddressEntity.fromJson(json.decode(str));

String confrimAddressEntityToJson(ConfrimAddressEntity data) => json.encode(data.toJson());

class ConfrimAddressEntity {
    String? label;
    Position? position;
    String? nearestLandmark;
    String? address;

    ConfrimAddressEntity({
        this.label,
        this.position,
        this.nearestLandmark,
        this.address,
    });

    factory ConfrimAddressEntity.fromJson(Map<String, dynamic> json) => ConfrimAddressEntity(
        label: json["label"],
        position: json["position"] == null ? null : Position.fromJson(json["position"]),
        nearestLandmark: json["nearest_landmark"],
        address: json["address"],
    );

    Map<String, dynamic> toJson() => {
        "label": label,
        "position": position?.toJson(),
        "nearest_landmark": nearestLandmark,
        "address": address,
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
