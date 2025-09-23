// To parse this JSON data, do
//
//     final updateAddressListModel = updateAddressListModelFromJson(jsonString);

import 'dart:convert';

UpdateAddressListModel updateAddressListModelFromJson(String str) => UpdateAddressListModel.fromJson(json.decode(str));

String updateAddressListModelToJson(UpdateAddressListModel data) => json.encode(data.toJson());

class UpdateAddressListModel {
    bool? success;
    String? message;
    Data? data;

    UpdateAddressListModel({
        this.success,
        this.message,
        this.data,
    });

    factory UpdateAddressListModel.fromJson(Map<String, dynamic> json) => UpdateAddressListModel(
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

    Data({
        this.id,
        this.label,
        this.position,
        this.nearestLandmark,
        this.address,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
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
