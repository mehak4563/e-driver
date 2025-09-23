// To parse this JSON data, do
//
//     final basicInfoModel = basicInfoModelFromJson(jsonString);

import 'dart:convert';

BasicInfoModel basicInfoModelFromJson(String str) =>
    BasicInfoModel.fromJson(json.decode(str));

String basicInfoModelToJson(BasicInfoModel data) => json.encode(data.toJson());

class BasicInfoModel {
  bool? success;
  String? message;
  List<dynamic>? data;

  BasicInfoModel({
    this.success,
    this.message,
    this.data,
  });

  factory BasicInfoModel.fromJson(Map<String, dynamic> json) => BasicInfoModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<dynamic>.from(json["data"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
      };
}
