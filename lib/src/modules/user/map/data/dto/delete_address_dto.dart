// To parse this JSON data, do
//
//     final deleteAddressModel = deleteAddressModelFromJson(jsonString);

import 'dart:convert';

DeleteAddressModel deleteAddressModelFromJson(String str) => DeleteAddressModel.fromJson(json.decode(str));

String deleteAddressModelToJson(DeleteAddressModel data) => json.encode(data.toJson());

class DeleteAddressModel {
    bool? success;
    String? message;
    List<dynamic>? data;

    DeleteAddressModel({
        this.success,
        this.message,
        this.data,
    });

    factory DeleteAddressModel.fromJson(Map<String, dynamic> json) => DeleteAddressModel(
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
