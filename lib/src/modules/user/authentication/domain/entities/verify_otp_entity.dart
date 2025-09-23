// To parse this JSON data, do
//
//     final verifyOtpEntity = verifyOtpEntityFromJson(jsonString);

import 'dart:convert';

VerifyOtpEntity verifyOtpEntityFromJson(String str) => VerifyOtpEntity.fromJson(json.decode(str));

String verifyOtpEntityToJson(VerifyOtpEntity data) => json.encode(data.toJson());

class VerifyOtpEntity {
    String? email;
    String? otpCode;

    VerifyOtpEntity({
        this.email,
        this.otpCode,
    });

    factory VerifyOtpEntity.fromJson(Map<String, dynamic> json) => VerifyOtpEntity(
        email: json["email"],
        otpCode: json["otp_code"],
    );

    Map<String, dynamic> toJson() => {
        "email": email,
        "otp_code": otpCode,
    };
}
