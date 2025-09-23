// To parse this JSON data, do
//
//     final postConfirmRegistrationEntity = postConfirmRegistrationEntityFromJson(jsonString);

import 'dart:convert';

PostConfirmRegistrationEntity postConfirmRegistrationEntityFromJson(String str) => PostConfirmRegistrationEntity.fromJson(json.decode(str));

String postConfirmRegistrationEntityToJson(PostConfirmRegistrationEntity data) => json.encode(data.toJson());

class PostConfirmRegistrationEntity {
    String? phone;
    int? status;

    PostConfirmRegistrationEntity({
        this.phone,
        this.status,
    });

    factory PostConfirmRegistrationEntity.fromJson(Map<String, dynamic> json) => PostConfirmRegistrationEntity(
        phone: json["phone"],
        status: json["status"],
    );

    Map<String, dynamic> toJson() => {
        "phone": phone,
        "status": status,
    };
}
