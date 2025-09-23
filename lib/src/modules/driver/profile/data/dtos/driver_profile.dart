// To parse this JSON data, do
//
//     final getDriverProfile = getDriverProfileFromJson(jsonString);

import 'dart:convert';

GetDriverProfile getDriverProfileFromJson(String str) => GetDriverProfile.fromJson(json.decode(str));

String getDriverProfileToJson(GetDriverProfile data) => json.encode(data.toJson());

class GetDriverProfile {
    bool? success;
    String? message;
    Data? data;

    GetDriverProfile({
        this.success,
        this.message,
        this.data,
    });

    factory GetDriverProfile.fromJson(Map<String, dynamic> json) => GetDriverProfile(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data?.toJson(),
    };
}

class Data {
    Profile? profile;
    Performance? performance;
    Identification? identification;

    Data({
        this.profile,
        this.performance,
        this.identification,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        profile: json["profile"] == null ? null : Profile.fromJson(json["profile"]),
        performance: json["performance"] == null ? null : Performance.fromJson(json["performance"]),
        identification: json["identification"] == null ? null : Identification.fromJson(json["identification"]),
    );

    Map<String, dynamic> toJson() => {
        "profile": profile?.toJson(),
        "performance": performance?.toJson(),
        "identification": identification?.toJson(),
    };
}

class Identification {
    License? license;
    Cnic? cnic;
    BankDetails? bankDetails;

    Identification({
        this.license,
        this.cnic,
        this.bankDetails,
    });

    factory Identification.fromJson(Map<String, dynamic> json) => Identification(
        license: json["license"] == null ? null : License.fromJson(json["license"]),
        cnic: json["cnic"] == null ? null : Cnic.fromJson(json["cnic"]),
        bankDetails: json["bankDetails"] == null ? null : BankDetails.fromJson(json["bankDetails"]),
    );

    Map<String, dynamic> toJson() => {
        "license": license?.toJson(),
        "cnic": cnic?.toJson(),
        "bankDetails": bankDetails?.toJson(),
    };
}

class BankDetails {
    dynamic bankName;
    dynamic accountNumber;

    BankDetails({
        this.bankName,
        this.accountNumber,
    });

    factory BankDetails.fromJson(Map<String, dynamic> json) => BankDetails(
        bankName: json["bankName"],
        accountNumber: json["accountNumber"],
    );

    Map<String, dynamic> toJson() => {
        "bankName": bankName,
        "accountNumber": accountNumber,
    };
}

class Cnic {
    String? cnicNumber;
    DateTime? issueDate;
    DateTime? expiryDate;
    String? cnicFront;
    String? cnicBack;

    Cnic({
        this.cnicNumber,
        this.issueDate,
        this.expiryDate,
        this.cnicFront,
        this.cnicBack,
    });

    factory Cnic.fromJson(Map<String, dynamic> json) => Cnic(
        cnicNumber: json["cnicNumber"],
        issueDate: json["issueDate"] == null ? null : DateTime.parse(json["issueDate"]),
        expiryDate: json["expiryDate"] == null ? null : DateTime.parse(json["expiryDate"]),
        cnicFront: json["cnicFront"],
        cnicBack: json["cnicBack"],
    );

    Map<String, dynamic> toJson() => {
        "cnicNumber": cnicNumber,
        "issueDate": issueDate?.toIso8601String(),
        "expiryDate": expiryDate?.toIso8601String(),
        "cnicFront": cnicFront,
        "cnicBack": cnicBack,
    };
}

class License {
    String? licenseNumber;
    DateTime? issueDate;
    DateTime? expiryDate;
    String? licenseFront;
    String? licenseBack;

    License({
        this.licenseNumber,
        this.issueDate,
        this.expiryDate,
        this.licenseFront,
        this.licenseBack,
    });

    factory License.fromJson(Map<String, dynamic> json) => License(
        licenseNumber: json["licenseNumber"],
        issueDate: json["issueDate"] == null ? null : DateTime.parse(json["issueDate"]),
        expiryDate: json["expiryDate"] == null ? null : DateTime.parse(json["expiryDate"]),
        licenseFront: json["licenseFront"],
        licenseBack: json["licenseBack"],
    );

    Map<String, dynamic> toJson() => {
        "licenseNumber": licenseNumber,
        "issueDate": issueDate?.toIso8601String(),
        "expiryDate": expiryDate?.toIso8601String(),
        "licenseFront": licenseFront,
        "licenseBack": licenseBack,
    };
}

class Performance {
    int? totalRides;
    int? rating;

    Performance({
        this.totalRides,
        this.rating,
    });

    factory Performance.fromJson(Map<String, dynamic> json) => Performance(
        totalRides: json["totalRides"],
        rating: json["rating"],
    );

    Map<String, dynamic> toJson() => {
        "totalRides": totalRides,
        "rating": rating,
    };
}

class Profile {
    String? profilePicture;
    String? name;
    String? email;
    String? phone;

    Profile({
        this.profilePicture,
        this.name,
        this.email,
        this.phone,
    });

    factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        profilePicture: json["profilePicture"],
        name: json["name"],
        email: json["email"],
        phone: json["phone"],
    );

    Map<String, dynamic> toJson() => {
        "profilePicture": profilePicture,
        "name": name,
        "email": email,
        "phone": phone,
    };
}
