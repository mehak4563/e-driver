// To parse this JSON data, do
//
//     final paymentEntity = paymentEntityFromJson(jsonString);

import 'dart:convert';

PaymentEntity paymentEntityFromJson(String str) =>
    PaymentEntity.fromJson(json.decode(str));

String paymentEntityToJson(PaymentEntity data) => json.encode(data.toJson());

class PaymentEntity {
  String? basketId;
  String? txnAmt;
  String? customerEmail;
  String? customerMobile;

  PaymentEntity({
    this.basketId,
    this.txnAmt,
    this.customerEmail,
    this.customerMobile,
  });

  factory PaymentEntity.fromJson(Map<String, dynamic> json) => PaymentEntity(
        basketId: json["basketId"],
        txnAmt: json["txnAmt"],
        customerEmail: json["customerEmail"],
        customerMobile: json["customerMobile"],
      );

  Map<String, dynamic> toJson() => {
        "basketId": basketId,
        "txnAmt": txnAmt,
        "customerEmail": customerEmail,
        "customerMobile": customerMobile,
      };
}
