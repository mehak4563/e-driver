// To parse this JSON data, do
//
//     final phoneRegistrationEntity = phoneRegistrationEntityFromJson(jsonString);

import 'dart:convert';

PhoneRegistrationEntity phoneRegistrationEntityFromJson(String str) => PhoneRegistrationEntity.fromJson(json.decode(str));

String phoneRegistrationEntityToJson(PhoneRegistrationEntity data) => json.encode(data.toJson());

class PhoneRegistrationEntity {
    String? phone;

    PhoneRegistrationEntity({
        this.phone,
    });

    factory PhoneRegistrationEntity.fromJson(Map<String, dynamic> json) => PhoneRegistrationEntity(
        phone: json["phone"],
    );

    Map<String, dynamic> toJson() => {
        "phone": phone,
    };
}
