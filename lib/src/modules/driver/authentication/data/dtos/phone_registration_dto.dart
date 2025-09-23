// To parse this JSON data, do
//
//     final phoneRegistrationModel = phoneRegistrationModelFromJson(jsonString);

import 'dart:convert';

PhoneRegistrationModel phoneRegistrationModelFromJson(String str) => PhoneRegistrationModel.fromJson(json.decode(str));

String phoneRegistrationModelToJson(PhoneRegistrationModel data) => json.encode(data.toJson());

class PhoneRegistrationModel {
    bool? success;
    String? message;
    List<dynamic>? data;

    PhoneRegistrationModel({
        this.success,
        this.message,
        this.data,
    });

    factory PhoneRegistrationModel.fromJson(Map<String, dynamic> json) => PhoneRegistrationModel(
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
