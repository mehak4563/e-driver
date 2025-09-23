// To parse this JSON data, do
//
//     final signUpEntity = signUpEntityFromJson(jsonString);

import 'dart:convert';

SignUpEntity signUpEntityFromJson(String str) => SignUpEntity.fromJson(json.decode(str));

String signUpEntityToJson(SignUpEntity data) => json.encode(data.toJson());

class SignUpEntity {
    String? name;
    String? email;
    String? phone;
    String? password;
    String? passwordConfirmation;
    String? role;

    SignUpEntity({
        this.name,
        this.email,
        this.phone,
        this.password,
        this.passwordConfirmation,
        this.role,
    });

    factory SignUpEntity.fromJson(Map<String, dynamic> json) => SignUpEntity(
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
        password: json["password"],
        passwordConfirmation: json["password_confirmation"],
        role: json["role"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "email": email,
        "phone": phone,
        "password": password,
        "password_confirmation": passwordConfirmation,
        "role": role,
    };
}
