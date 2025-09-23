// To parse this JSON data, do
//
//     final registrationEntity = registrationEntityFromJson(jsonString);

import 'dart:convert';

RegistrationEntity registrationEntityFromJson(String str) =>
    RegistrationEntity.fromJson(json.decode(str));

String registrationEntityToJson(RegistrationEntity data) =>
    json.encode(data.toJson());

class RegistrationEntity {
  String? phone;
  int? status;

  RegistrationEntity({
    this.phone,
    this.status,
  });

  factory RegistrationEntity.fromJson(Map<String, dynamic> json) =>
      RegistrationEntity(
        phone: json["phone"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "phone": phone,
        "status": status,
      };
}
