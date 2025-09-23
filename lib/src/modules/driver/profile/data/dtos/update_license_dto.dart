// To parse this JSON data, do
//
//     final updateLicenseModel = updateLicenseModelFromJson(jsonString);

import 'dart:convert';

UpdateLicenseModel updateLicenseModelFromJson(String str) => UpdateLicenseModel.fromJson(json.decode(str));

String updateLicenseModelToJson(UpdateLicenseModel data) => json.encode(data.toJson());

class UpdateLicenseModel {
    bool? success;
    String? message;
    Data? data;

    UpdateLicenseModel({
        this.success,
        this.message,
        this.data,
    });

    factory UpdateLicenseModel.fromJson(Map<String, dynamic> json) => UpdateLicenseModel(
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
    User? user;

    Data({
        this.user,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
    };
}

class User {
    String? licenseFront;
    String? licenseBack;
    String? licenseNumber;
    DateTime? licenseIssueDate;
    DateTime? licenseExpiryDate;

    User({
        this.licenseFront,
        this.licenseBack,
        this.licenseNumber,
        this.licenseIssueDate,
        this.licenseExpiryDate,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        licenseFront: json["license_front"],
        licenseBack: json["license_back"],
        licenseNumber: json["license_number"],
        licenseIssueDate: json["license_issue_date"] == null ? null : DateTime.parse(json["license_issue_date"]),
        licenseExpiryDate: json["license_expiry_date"] == null ? null : DateTime.parse(json["license_expiry_date"]),
    );

    Map<String, dynamic> toJson() => {
        "license_front": licenseFront,
        "license_back": licenseBack,
        "license_number": licenseNumber,
        "license_issue_date": licenseIssueDate?.toIso8601String(),
        "license_expiry_date": licenseExpiryDate?.toIso8601String(),
    };
}
