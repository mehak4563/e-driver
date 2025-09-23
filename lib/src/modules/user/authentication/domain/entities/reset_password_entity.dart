// To parse this JSON data, do
//
//     final resetPasswordEntity = resetPasswordEntityFromJson(jsonString);

import 'dart:convert';

ResetPasswordEntity resetPasswordEntityFromJson(String str) => ResetPasswordEntity.fromJson(json.decode(str));

String resetPasswordEntityToJson(ResetPasswordEntity data) => json.encode(data.toJson());

class ResetPasswordEntity {
    String? email;
    String? otp;
    String? password;
    String? passwordConfirmation;

    ResetPasswordEntity({
        this.email,
        this.otp,
        this.password,
        this.passwordConfirmation,
    });

    factory ResetPasswordEntity.fromJson(Map<String, dynamic> json) => ResetPasswordEntity(
        email: json["email"],
        otp: json["otp"],
        password: json["password"],
        passwordConfirmation: json["password_confirmation"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "otp": otp,
        "password": password,
        "password_confirmation": passwordConfirmation,
    };
}
