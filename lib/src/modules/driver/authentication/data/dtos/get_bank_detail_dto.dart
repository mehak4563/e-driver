// To parse this JSON data, do
//
//     final getBankDetailsModel = getBankDetailsModelFromJson(jsonString);

import 'dart:convert';

GetBankDetailsModel getBankDetailsModelFromJson(String str) => GetBankDetailsModel.fromJson(json.decode(str));

String getBankDetailsModelToJson(GetBankDetailsModel data) => json.encode(data.toJson());

class GetBankDetailsModel {
    bool? success;
    String? message;
    Data? data;

    GetBankDetailsModel({
        this.success,
        this.message,
        this.data,
    });

    factory GetBankDetailsModel.fromJson(Map<String, dynamic> json) => GetBankDetailsModel(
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
    List<Bank>? banks;

    Data({
        this.banks,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        banks: json["banks"] == null ? [] : List<Bank>.from(json["banks"]!.map((x) => Bank.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "banks": banks == null ? [] : List<dynamic>.from(banks!.map((x) => x.toJson())),
    };
}

class Bank {
    int? id;
    String? bankName;
    String? bankCode;
    String? logoUrl;
    DateTime? createdAt;
    DateTime? updatedAt;

    Bank({
        this.id,
        this.bankName,
        this.bankCode,
        this.logoUrl,
        this.createdAt,
        this.updatedAt,
    });

    factory Bank.fromJson(Map<String, dynamic> json) => Bank(
        id: json["id"],
        bankName: json["bankName"],
        bankCode: json["bankCode"],
        logoUrl: json["logoUrl"],
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "bankName": bankName,
        "bankCode": bankCode,
        "logoUrl": logoUrl,
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}
