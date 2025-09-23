// To parse this JSON data, do
//
//     final cnicModel = cnicModelFromJson(jsonString);

import 'dart:convert';

CnicModel cnicModelFromJson(String str) => CnicModel.fromJson(json.decode(str));

String cnicModelToJson(CnicModel data) => json.encode(data.toJson());

class CnicModel {
    bool? success;
    String? message;
    List<dynamic>? data;

    CnicModel({
        this.success,
        this.message,
        this.data,
    });

    factory CnicModel.fromJson(Map<String, dynamic> json) => CnicModel(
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
