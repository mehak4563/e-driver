// To parse this JSON data, do
//
//     final bankDetailsEntity = bankDetailsEntityFromJson(jsonString);

import 'dart:convert';

BankDetailsEntity bankDetailsEntityFromJson(String str) => BankDetailsEntity.fromJson(json.decode(str));

String bankDetailsEntityToJson(BankDetailsEntity data) => json.encode(data.toJson());

class BankDetailsEntity {
    String? phone;
    String? bankName;
    String? accountNumber;

    BankDetailsEntity({
        this.phone,
        this.bankName,
        this.accountNumber,
    });

    factory BankDetailsEntity.fromJson(Map<String, dynamic> json) => BankDetailsEntity(
        phone: json["phone"],
        bankName: json["bankName"],
        accountNumber: json["accountNumber"],
    );

    Map<String, dynamic> toJson() => {
        "phone": phone,
        "bankName": bankName,
        "accountNumber": accountNumber,
    };
}
