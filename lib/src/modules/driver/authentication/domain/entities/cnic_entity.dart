// To parse this JSON data, do
//
//     final cnicEntity = cnicEntityFromJson(jsonString);

import 'dart:convert';

CnicEntity cnicEntityFromJson(String str) => CnicEntity.fromJson(json.decode(str));

String cnicEntityToJson(CnicEntity data) => json.encode(data.toJson());

class CnicEntity {
    String? phone;
    String? cnicNumber;
    String? issueDate;
    String? expireDate;

    CnicEntity({
        this.phone,
        this.cnicNumber,
        this.issueDate,
        this.expireDate,
    });

    factory CnicEntity.fromJson(Map<String, String> json) => CnicEntity(
        phone: json["phone"],
        cnicNumber: json["cnicNumber"],
        issueDate: json["IssueDate"],
        expireDate: json["ExpireDate"],
    );

    Map<String, String> toJson() => {
        "phone": phone??'',
        "cnicNumber": cnicNumber??'',
        "IssueDate": issueDate??'',
        "ExpireDate": expireDate??'',
    };
}
