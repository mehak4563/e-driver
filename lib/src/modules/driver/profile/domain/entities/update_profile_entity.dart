// To parse this JSON data, do
//
//     final updateDriverProfileEntity = updateDriverProfileEntityFromJson(jsonString);

import 'dart:convert';

UpdateDriverProfileEntity updateDriverProfileEntityFromJson(String str) =>
    UpdateDriverProfileEntity.fromJson(json.decode(str));

String updateDriverProfileEntityToJson(UpdateDriverProfileEntity data) =>
    json.encode(data.toJson());

class UpdateDriverProfileEntity {
  String? name;
  String? email;

  UpdateDriverProfileEntity({
    this.name,
    this.email,
    // this.password,
    // this.passwordConfirmation,
  });

  factory UpdateDriverProfileEntity.fromJson(Map<String, String> json) =>
      UpdateDriverProfileEntity(
        name: json["name"],
        email: json["email"],
        // password: json["password"],
        // passwordConfirmation: json["password_confirmation"],
      );

  Map<String, String> toJson() => {
        "name": name ?? '',
        "email": email ?? '',
        // "password": password??'',
        // "password_confirmation": passwordConfirmation??'',
      };
}
