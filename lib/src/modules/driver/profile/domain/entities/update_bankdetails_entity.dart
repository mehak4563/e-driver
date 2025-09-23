// To parse this JSON data, do
//
//     final updateBankDetailsEntity = updateBankDetailsEntityFromJson(jsonString);

import 'dart:convert';

UpdateBankDetailsEntity updateBankDetailsEntityFromJson(String str) => UpdateBankDetailsEntity.fromJson(json.decode(str));

String updateBankDetailsEntityToJson(UpdateBankDetailsEntity data) => json.encode(data.toJson());

class   UpdateBankDetailsEntity {
    String? bankName;
    String? accountNumber;

    UpdateBankDetailsEntity({
        this.bankName,
        this.accountNumber,
    });

    factory UpdateBankDetailsEntity.fromJson(Map<String, dynamic> json) => UpdateBankDetailsEntity(
        bankName: json["bankName"],
        accountNumber: json["accountNumber"],
    );

    Map<String, dynamic> toJson() => {
        "bankName": bankName,
        "accountNumber": accountNumber,
    };
}
