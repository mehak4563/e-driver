// To parse this JSON data, do
//
//     final paymentModel = paymentModelFromJson(jsonString);

import 'dart:convert';

PaymentModel paymentModelFromJson(String str) =>
    PaymentModel.fromJson(json.decode(str));

String paymentModelToJson(PaymentModel data) => json.encode(data.toJson());

class PaymentModel {
  bool? success;
  String? paymentUrl;
  FormData? formData;
  String? redirectMethod;

  PaymentModel({
    this.success,
    this.paymentUrl,
    this.formData,
    this.redirectMethod,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) => PaymentModel(
        success: json["success"],
        paymentUrl: json["paymentUrl"],
        formData: json["formData"] == null
            ? null
            : FormData.fromJson(json["formData"]),
        redirectMethod: json["redirectMethod"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "paymentUrl": paymentUrl,
        "formData": formData?.toJson(),
        "redirectMethod": redirectMethod,
      };
}

class FormData {
  String? merchantId;
  String? merchantName;
  String? token;
  String? proccode;
  String? txnamt;
  String? customerMobileNo;
  String? customerEmailAddress;
  String? signature;
  String? version;
  String? txndesc;
  String? successUrl;
  String? failureUrl;
  String? basketId;
  DateTime? orderDate;
  String? checkoutUrl;
  String? currencyCode;
  String? tranType;

  FormData({
    this.merchantId,
    this.merchantName,
    this.token,
    this.proccode,
    this.txnamt,
    this.customerMobileNo,
    this.customerEmailAddress,
    this.signature,
    this.version,
    this.txndesc,
    this.successUrl,
    this.failureUrl,
    this.basketId,
    this.orderDate,
    this.checkoutUrl,
    this.currencyCode,
    this.tranType,
  });

  factory FormData.fromJson(Map<String, dynamic> json) => FormData(
        merchantId: json["MERCHANT_ID"],
        merchantName: json["MERCHANT_NAME"],
        token: json["TOKEN"],
        proccode: json["PROCCODE"],
        txnamt: json["TXNAMT"],
        customerMobileNo: json["CUSTOMER_MOBILE_NO"],
        customerEmailAddress: json["CUSTOMER_EMAIL_ADDRESS"],
        signature: json["SIGNATURE"],
        version: json["VERSION"],
        txndesc: json["TXNDESC"],
        successUrl: json["SUCCESS_URL"],
        failureUrl: json["FAILURE_URL"],
        basketId: json["BASKET_ID"],
        orderDate: json["ORDER_DATE"] == null
            ? null
            : DateTime.parse(json["ORDER_DATE"]),
        checkoutUrl: json["CHECKOUT_URL"],
        currencyCode: json["CURRENCY_CODE"],
        tranType: json["TRAN_TYPE"],
      );

  Map<String, dynamic> toJson() => {
        "MERCHANT_ID": merchantId,
        "MERCHANT_NAME": merchantName,
        "TOKEN": token,
        "PROCCODE": proccode,
        "TXNAMT": txnamt,
        "CUSTOMER_MOBILE_NO": customerMobileNo,
        "CUSTOMER_EMAIL_ADDRESS": customerEmailAddress,
        "SIGNATURE": signature,
        "VERSION": version,
        "TXNDESC": txndesc,
        "SUCCESS_URL": successUrl,
        "FAILURE_URL": failureUrl,
        "BASKET_ID": basketId,
        "ORDER_DATE":
            "${orderDate!.year.toString().padLeft(4, '0')}-${orderDate!.month.toString().padLeft(2, '0')}-${orderDate!.day.toString().padLeft(2, '0')}",
        "CHECKOUT_URL": checkoutUrl,
        "CURRENCY_CODE": currencyCode,
        "TRAN_TYPE": tranType,
      };
}
