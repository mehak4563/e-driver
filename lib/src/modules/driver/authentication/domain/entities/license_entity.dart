// To parse this JSON data, do
//
//     final licenseEntity = licenseEntityFromJson(jsonString);

import 'dart:convert';

LicenseEntity licenseEntityFromJson(String str) => LicenseEntity.fromJson(json.decode(str));

String licenseEntityToJson(LicenseEntity data) => json.encode(data.toJson());

class LicenseEntity {
    String? phone;
    String? licenseNumber;
    String? issueDate;
    String? expireDate;

    LicenseEntity({
        this.phone,
        this.licenseNumber,
        this.issueDate,
        this.expireDate,
    });

    factory LicenseEntity.fromJson(Map<String, String> json) => LicenseEntity(
        phone: json["phone"],
        licenseNumber: json["licenseNumber"],
        issueDate: json["IssueDate"],
        expireDate: json["ExpireDate"],
    );

    Map<String, String> toJson() => {
        "phone": phone??'',
        "licenseNumber": licenseNumber??'',
        "IssueDate": issueDate??'',
        "ExpireDate": expireDate??'',
    };
}
