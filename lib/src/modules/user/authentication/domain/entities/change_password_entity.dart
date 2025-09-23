// To parse this JSON data, do
//
//     final changePasswordEntity = changePasswordEntityFromJson(jsonString);

import 'dart:convert';

ChangePasswordEntity changePasswordEntityFromJson(String str) => ChangePasswordEntity.fromJson(json.decode(str));

String changePasswordEntityToJson(ChangePasswordEntity data) => json.encode(data.toJson());

class ChangePasswordEntity {
    String? currentPassword;
    String? newPassword;
    String? confirmPassword;

    ChangePasswordEntity({
        this.currentPassword,
        this.newPassword,
        this.confirmPassword,
    });

    factory ChangePasswordEntity.fromJson(Map<String, dynamic> json) => ChangePasswordEntity(
        currentPassword: json["current_password"],
        newPassword: json["new_password"],
        confirmPassword: json["confirm_password"],
    );

    Map<String, dynamic> toJson() => {
        "current_password": currentPassword,
        "new_password": newPassword,
        "confirm_password": confirmPassword,
    };
}
