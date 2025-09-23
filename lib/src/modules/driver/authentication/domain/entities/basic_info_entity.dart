// To parse this JSON data, do
//
//     final basicInfoEntity = basicInfoEntityFromJson(jsonString);

import 'dart:convert';

BasicInfoEntity basicInfoEntityFromJson(String str) => BasicInfoEntity.fromJson(json.decode(str));

String basicInfoEntityToJson(BasicInfoEntity data) => json.encode(data.toJson());

class BasicInfoEntity {
    String? name;
    String? phone;
    String? email;
    String? password;
    String? confirmPassword;

    BasicInfoEntity({
        this.name,
        this.phone,
        this.email,
        this.password,
        this.confirmPassword,
    });

    factory BasicInfoEntity.fromJson(Map<String, String> json) => BasicInfoEntity(
        name: json["name"],
        phone: json["phone"],
        email: json["email"],
        password: json["password"],
        confirmPassword: json["confirmPassword"],
    );

    Map<String, String> toJson() => {
        "name": name??'',
        "phone": phone??'',
        "email": email??'',
        "password": password??'',
        "confirmPassword": confirmPassword??'',
    };
}
