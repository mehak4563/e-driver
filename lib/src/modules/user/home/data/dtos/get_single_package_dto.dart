// To parse this JSON data, do
//
//     final getSinglePackagesModel = getSinglePackagesModelFromJson(jsonString);

import 'dart:convert';

GetSinglePackagesModel getSinglePackagesModelFromJson(String str) => GetSinglePackagesModel.fromJson(json.decode(str));

String getSinglePackagesModelToJson(GetSinglePackagesModel data) => json.encode(data.toJson());

class GetSinglePackagesModel {
    bool? success;
    String? message;
    Data? data;

    GetSinglePackagesModel({
        this.success,
        this.message,
        this.data,
    });

    factory GetSinglePackagesModel.fromJson(Map<String, dynamic> json) => GetSinglePackagesModel(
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
    String? name;
    String? rate;
    String? calculationCriteria;
    DateTime? createdAt;
    DateTime? updatedAt;

    Data({
        this.id,
        this.name,
        this.rate,
        this.calculationCriteria,
        this.createdAt,
        this.updatedAt,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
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
