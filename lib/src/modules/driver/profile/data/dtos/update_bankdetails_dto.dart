// To parse this JSON data, do
//
//     final updateBankDetailsModel = updateBankDetailsModelFromJson(jsonString);

import 'dart:convert';

UpdateBankDetailsModel updateBankDetailsModelFromJson(String str) => UpdateBankDetailsModel.fromJson(json.decode(str));

String updateBankDetailsModelToJson(UpdateBankDetailsModel data) => json.encode(data.toJson());

class UpdateBankDetailsModel {
    bool? success;
    String? message;
    Data? data;

    UpdateBankDetailsModel({
        this.success,
        this.message,
        this.data,
    });

    factory UpdateBankDetailsModel.fromJson(Map<String, dynamic> json) => UpdateBankDetailsModel(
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
    String? bankName;
    String? accountNumber;

    User({
        this.bankName,
        this.accountNumber,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        bankName: json["bank_name"],
        accountNumber: json["account_number"],
    );

    Map<String, dynamic> toJson() => {
        "bank_name": bankName,
        "account_number": accountNumber,
    };
}
