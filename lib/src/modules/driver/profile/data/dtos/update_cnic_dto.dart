// To parse this JSON data, do
//
//     final updateCnicModel = updateCnicModelFromJson(jsonString);

import 'dart:convert';

UpdateCnicModel updateCnicModelFromJson(String str) => UpdateCnicModel.fromJson(json.decode(str));

String updateCnicModelToJson(UpdateCnicModel data) => json.encode(data.toJson());

class UpdateCnicModel {
    bool? success;
    String? message;
    Data? data;

    UpdateCnicModel({
        this.success,
        this.message,
        this.data,
    });

    factory UpdateCnicModel.fromJson(Map<String, dynamic> json) => UpdateCnicModel(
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
    String? cnicNumber;
    String? cnicFront;
    String? cnicBack;
    DateTime? cnicIssueDate;
    DateTime? cnicExpiryDate;

    User({
        this.cnicNumber,
        this.cnicFront,
        this.cnicBack,
        this.cnicIssueDate,
        this.cnicExpiryDate,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        cnicNumber: json["cnic_number"],
        cnicFront: json["cnic_front"],
        cnicBack: json["cnic_back"],
        cnicIssueDate: json["cnic_issue_date"] == null ? null : DateTime.parse(json["cnic_issue_date"]),
        cnicExpiryDate: json["cnic_expiry_date"] == null ? null : DateTime.parse(json["cnic_expiry_date"]),
    );

    Map<String, dynamic> toJson() => {
        "cnic_number": cnicNumber,
        "cnic_front": cnicFront,
        "cnic_back": cnicBack,
        "cnic_issue_date": cnicIssueDate?.toIso8601String(),
        "cnic_expiry_date": cnicExpiryDate?.toIso8601String(),
    };
}
