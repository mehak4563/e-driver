// To parse this JSON data, do
//
//     final updateProfileEntity = updateProfileEntityFromJson(jsonString);

import 'dart:convert';

UpdateProfileEntity updateProfileEntityFromJson(String str) =>
    UpdateProfileEntity.fromJson(json.decode(str));

String updateProfileEntityToJson(UpdateProfileEntity data) =>
    json.encode(data.toJson());

class UpdateProfileEntity {
  String? name;
  String? phone;

  UpdateProfileEntity({
    this.name,
    this.phone,
  });

  factory UpdateProfileEntity.fromJson(Map<String, String> json) =>
      UpdateProfileEntity(
        name: json["name"],
        phone: json["phone"],
      );

  Map<String, String> toJson() => {
        "name": name ?? '',
        "phone": phone ?? '',
      };
}
