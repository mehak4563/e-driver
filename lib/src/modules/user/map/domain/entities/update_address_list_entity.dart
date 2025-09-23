// To parse this JSON data, do
//
//     final updateAddressListEntity = updateAddressListEntityFromJson(jsonString);

import 'dart:convert';

UpdateAddressListEntity updateAddressListEntityFromJson(String str) => UpdateAddressListEntity.fromJson(json.decode(str));

String updateAddressListEntityToJson(UpdateAddressListEntity data) => json.encode(data.toJson());

class UpdateAddressListEntity {
    int? id;
    String? label;
    Position? position;
    String? nearestLandmark;
    String? address;

    UpdateAddressListEntity({
        this.id,
        this.label,
        this.position,
        this.nearestLandmark,
        this.address,
    });

    factory UpdateAddressListEntity.fromJson(Map<String, dynamic> json) => UpdateAddressListEntity(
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
