// To parse this JSON data, do
//
//     final updateLicenseEntity = updateLicenseEntityFromJson(jsonString);

import 'dart:convert';

UpdateLicenseEntity updateLicenseEntityFromJson(String str) => UpdateLicenseEntity.fromJson(json.decode(str));

String updateLicenseEntityToJson(UpdateLicenseEntity data) => json.encode(data.toJson());

class UpdateLicenseEntity {
    String? licenseNumber;
    String? issueDate;
    String? expiryDate;

    UpdateLicenseEntity({
        this.licenseNumber,
        this.issueDate,
        this.expiryDate,
    });

    factory UpdateLicenseEntity.fromJson(Map<String, String> json) => UpdateLicenseEntity(
        licenseNumber: json["licenseNumber"],
        issueDate: json["issueDate"],
        expiryDate: json["expiryDate"],
    );

    Map<String, String> toJson() => {
        "licenseNumber": licenseNumber??'',
        "issueDate": issueDate??'',
        "expiryDate": expiryDate??'',
    };
}
