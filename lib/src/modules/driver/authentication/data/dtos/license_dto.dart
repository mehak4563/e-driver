// To parse this JSON data, do
//
//     final licenseModel = licenseModelFromJson(jsonString);

import 'dart:convert';

LicenseModel licenseModelFromJson(String str) => LicenseModel.fromJson(json.decode(str));

String licenseModelToJson(LicenseModel data) => json.encode(data.toJson());

class LicenseModel {
    bool? success;
    String? message;
    List<dynamic>? data;

    LicenseModel({
        this.success,
        this.message,
        this.data,
    });

    factory LicenseModel.fromJson(Map<String, dynamic> json) => LicenseModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<dynamic>.from(json["data"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
    };
}
