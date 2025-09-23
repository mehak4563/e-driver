// To parse this JSON data, do
//
//     final getAllPackagesModel = getAllPackagesModelFromJson(jsonString);

import 'dart:convert';

GetAllPackagesModel getAllPackagesModelFromJson(String str) => GetAllPackagesModel.fromJson(json.decode(str));

String getAllPackagesModelToJson(GetAllPackagesModel data) => json.encode(data.toJson());

class GetAllPackagesModel {
    bool? success;
    String? message;
    List<Datum>? data;

    GetAllPackagesModel({
        this.success,
        this.message,
        this.data,
    });

    factory GetAllPackagesModel.fromJson(Map<String, dynamic> json) => GetAllPackagesModel(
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
    String? name;
    String? rate;
    String? calculationCriteria;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.name,
        this.rate,
        this.calculationCriteria,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        name: json["name"],
        rate: json["rate"],
        calculationCriteria: json["calculation_criteria"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "rate": rate,
        "calculation_criteria": calculationCriteria,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
