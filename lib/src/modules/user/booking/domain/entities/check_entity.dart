// To parse this JSON data, do
//
//     final checkOutEntity = checkOutEntityFromJson(jsonString);

import 'dart:convert';

CheckOutEntity checkOutEntityFromJson(String str) => CheckOutEntity.fromJson(json.decode(str));

String checkOutEntityToJson(CheckOutEntity data) => json.encode(data.toJson());

class CheckOutEntity {
    int? packageId;
    int? locationId;
    String? calculationCriteria;
    int? count;
    int? totalCost;

    CheckOutEntity({
        this.packageId,
        this.locationId,
        this.calculationCriteria,
        this.count,
        this.totalCost,
    });

    factory CheckOutEntity.fromJson(Map<String, dynamic> json) => CheckOutEntity(
        packageId: json["package_id"],
        locationId: json["location_id"],
        calculationCriteria: json["calculation_criteria"],
        count: json["count"],
        totalCost: json["total_cost"],
    );

    Map<String, dynamic> toJson() => {
        "package_id": packageId,
        "location_id": locationId,
        "calculation_criteria": calculationCriteria,
        "count": count,
        "total_cost": totalCost,
    };
}
