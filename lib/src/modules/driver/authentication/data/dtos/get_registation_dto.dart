// To parse this JSON data, do
//
//     final getRegistrationModel = getRegistrationModelFromJson(jsonString);

import 'dart:convert';

GetRegistrationModel getRegistrationModelFromJson(String str) =>
    GetRegistrationModel.fromJson(json.decode(str));

String getRegistrationModelToJson(GetRegistrationModel data) =>
    json.encode(data.toJson());

class GetRegistrationModel {
  bool? success;
  String? message;
  Data? data;

  GetRegistrationModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetRegistrationModel.fromJson(Map<String, dynamic> json) =>
      GetRegistrationModel(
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
  bool? basicInformation;
  bool? cnic;
  bool? license;
  bool? bankDetail;

  Data({
    this.basicInformation,
    this.cnic,
    this.license,
    this.bankDetail,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        basicInformation: json["basicInformation"],
        cnic: json["CNIC"],
        license: json["License"],
        bankDetail: json["Bank Detail"],
      );

  Map<String, dynamic> toJson() => {
        "basicInformation": basicInformation,
        "CNIC": cnic,
        "License": license,
        "Bank Detail": bankDetail,
      };
}
