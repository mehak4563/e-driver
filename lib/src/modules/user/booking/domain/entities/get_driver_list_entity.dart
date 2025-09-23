// To parse this JSON data, do
//
//     final getDriverListEntity = getDriverListEntityFromJson(jsonString);

import 'dart:convert';

GetDriverListEntity getDriverListEntityFromJson(String str) => GetDriverListEntity.fromJson(json.decode(str));

String getDriverListEntityToJson(GetDriverListEntity data) => json.encode(data.toJson());

class GetDriverListEntity {
    String? calculationCriteria;

    GetDriverListEntity({
        this.calculationCriteria,
    });

    factory GetDriverListEntity.fromJson(Map<String, dynamic> json) => GetDriverListEntity(
        calculationCriteria: json["calculation_criteria"],
    );

    Map<String, dynamic> toJson() => {
        "calculation_criteria": calculationCriteria,
    };
}
