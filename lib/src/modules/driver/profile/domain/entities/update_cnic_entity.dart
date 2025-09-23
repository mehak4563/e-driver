// To parse this JSON data, do
//
//     final updateCnicEntity = updateCnicEntityFromJson(jsonString);

import 'dart:convert';

UpdateCnicEntity updateCnicEntityFromJson(String str) => UpdateCnicEntity.fromJson(json.decode(str));

String updateCnicEntityToJson(UpdateCnicEntity data) => json.encode(data.toJson());

class UpdateCnicEntity {
    String? cnicNumber;
    String? issueDate;
    String? expiryDate;

    UpdateCnicEntity({
        this.cnicNumber,
        this.issueDate,
        this.expiryDate,
    });

    factory UpdateCnicEntity.fromJson(Map<String, String> json) => UpdateCnicEntity(
        cnicNumber: json["cnicNumber"],
        issueDate: json["issueDate"],
        expiryDate: json["expiryDate"],
    );

    Map<String, String> toJson() => {
        "cnicNumber": cnicNumber??'',
        "issueDate": issueDate??'',
        "expiryDate": expiryDate??'',
    };
}
