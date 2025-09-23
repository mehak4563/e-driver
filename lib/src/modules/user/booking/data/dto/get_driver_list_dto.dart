// To parse this JSON data, do
//
//     final getDriverListModel = getDriverListModelFromJson(jsonString);

import 'dart:convert';

GetDriverListModel getDriverListModelFromJson(String str) => GetDriverListModel.fromJson(json.decode(str));

String getDriverListModelToJson(GetDriverListModel data) => json.encode(data.toJson());

class GetDriverListModel {
    bool? success;
    String? message;
    List<Datum>? data;

    GetDriverListModel({
        this.success,
        this.message,
        this.data,
    });

    factory GetDriverListModel.fromJson(Map<String, dynamic> json) => GetDriverListModel(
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
    Location? location;
    String? name;
    int? rating;
    int? completedRides;
    String? rate;
    String? calculationCriteria;

    Datum({
        this.id,
        this.location,
        this.name,
        this.rating,
        this.completedRides,
        this.rate,
        this.calculationCriteria,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        location: json["location"] == null ? null : Location.fromJson(json["location"]),
        name: json["name"],
        rating: json["rating"],
        completedRides: json["completed_rides"],
        rate: json["rate"],
        calculationCriteria: json["calculation_criteria"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "location": location?.toJson(),
        "name": name,
        "rating": rating,
        "completed_rides": completedRides,
        "rate": rate,
        "calculation_criteria": calculationCriteria,
    };
}

class Location {
    String? address;
    String? lat;
    String? long;

    Location({
        this.address,
        this.lat,
        this.long,
    });

    factory Location.fromJson(Map<String, dynamic> json) => Location(
        address: json["address"],
        lat: json["lat"],
        long: json["long"],
    );

    Map<String, dynamic> toJson() => {
        "address": address,
        "lat": lat,
        "long": long,
    };
}
