// To parse this JSON data, do
//
//     final signInEntity = signInEntityFromJson(jsonString);

import 'dart:convert';

SignInEntity signInEntityFromJson(String str) => SignInEntity.fromJson(json.decode(str));

String signInEntityToJson(SignInEntity data) => json.encode(data.toJson());

class SignInEntity {
    String? email;
    String? password;

    SignInEntity({
        this.email,
        this.password,
    });

    factory SignInEntity.fromJson(Map<String, dynamic> json) => SignInEntity(
        email: json["email"],
        password: json["password"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "password": password,
    };
}
