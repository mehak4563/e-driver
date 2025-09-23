// To parse this JSON data, do
//
//     final checkOutModel = checkOutModelFromJson(jsonString);

import 'dart:convert';

CheckOutModel checkOutModelFromJson(String str) => CheckOutModel.fromJson(json.decode(str));

String checkOutModelToJson(CheckOutModel data) => json.encode(data.toJson());

class CheckOutModel {
    bool? success;
    String? message;
    Data? data;

    CheckOutModel({
        this.success,
        this.message,
        this.data,
    });

    factory CheckOutModel.fromJson(Map<String, dynamic> json) => CheckOutModel(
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
    int? bookingId;
    Driver? driver;
    Location? location;
    Package? package;
    CostBreakdown? costBreakdown;

    Data({
        this.bookingId,
        this.driver,
        this.location,
        this.package,
        this.costBreakdown,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        bookingId: json["booking_id"],
        driver: json["driver"] == null ? null : Driver.fromJson(json["driver"]),
        location: json["location"] == null ? null : Location.fromJson(json["location"]),
        package: json["package"] == null ? null : Package.fromJson(json["package"]),
        costBreakdown: json["cost_breakdown"] == null ? null : CostBreakdown.fromJson(json["cost_breakdown"]),
    );

    Map<String, dynamic> toJson() => {
        "booking_id": bookingId,
        "driver": driver?.toJson(),
        "location": location?.toJson(),
        "package": package?.toJson(),
        "cost_breakdown": costBreakdown?.toJson(),
    };
}

class CostBreakdown {
    String? currency;
    String? baseCost;
    String? platformFee;
    String? vat;
    String? total;

    CostBreakdown({
        this.currency,
        this.baseCost,
        this.platformFee,
        this.vat,
        this.total,
    });

    factory CostBreakdown.fromJson(Map<String, dynamic> json) => CostBreakdown(
        currency: json["currency"],
        baseCost: json["base_cost"],
        platformFee: json["platform_fee"],
        vat: json["VAT"],
        total: json["total"],
    );

    Map<String, dynamic> toJson() => {
        "currency": currency,
        "base_cost": baseCost,
        "platform_fee": platformFee,
        "VAT": vat,
        "total": total,
    };
}

class Driver {
    int? id;
    String? name;
    int? rating;
    int? completedRides;

    Driver({
        this.id,
        this.name,
        this.rating,
        this.completedRides,
    });

    factory Driver.fromJson(Map<String, dynamic> json) => Driver(
        id: json["id"],
        name: json["name"],
        rating: json["rating"],
        completedRides: json["completed_rides"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "rating": rating,
        "completed_rides": completedRides,
    };
}

class Location {
    int? id;
    String? label;
    Position? position;
    String? nearestLandmark;
    String? address;

    Location({
        this.id,
        this.label,
        this.position,
        this.nearestLandmark,
        this.address,
    });

    factory Location.fromJson(Map<String, dynamic> json) => Location(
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

class Package {
    int? id;
    String? name;

    Package({
        this.id,
        this.name,
    });

    factory Package.fromJson(Map<String, dynamic> json) => Package(
        id: json["id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
    };
}
