// To parse this JSON data, do
//
//     final forgotPasswordEntity = forgotPasswordEntityFromJson(jsonString);

import 'dart:convert';

ForgotPasswordEntity forgotPasswordEntityFromJson(String str) => ForgotPasswordEntity.fromJson(json.decode(str));

String forgotPasswordEntityToJson(ForgotPasswordEntity data) => json.encode(data.toJson());

class ForgotPasswordEntity {
    String? email;

    ForgotPasswordEntity({
        this.email,
    });

    factory ForgotPasswordEntity.fromJson(Map<String, dynamic> json) => ForgotPasswordEntity(
        email: json["email"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
    };
}
