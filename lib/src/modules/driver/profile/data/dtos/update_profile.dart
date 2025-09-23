// To parse this JSON data, do
//
//     final updateDriverProfileModel = updateDriverProfileModelFromJson(jsonString);

import 'dart:convert';

UpdateDriverProfileModel updateDriverProfileModelFromJson(String str) => UpdateDriverProfileModel.fromJson(json.decode(str));

String updateDriverProfileModelToJson(UpdateDriverProfileModel data) => json.encode(data.toJson());

class UpdateDriverProfileModel {
    bool? success;
    String? message;
    Data? data;

    UpdateDriverProfileModel({
        this.success,
        this.message,
        this.data,
    });

    factory UpdateDriverProfileModel.fromJson(Map<String, dynamic> json) => UpdateDriverProfileModel(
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
    User? user;

    Data({
        this.user,
    });

    factory Data.fromJson(Map<String, dynamic> json) => Data(
        user: json["user"] == null ? null : User.fromJson(json["user"]),
    );

    Map<String, dynamic> toJson() => {
        "user": user?.toJson(),
    };
}

class User {
    int? id;
    String? name;
    String? email;
    String? image;

    User({
        this.id,
        this.name,
        this.email,
        this.image,
    });

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        name: json["name"],
        email: json["email"],
        image: json["image"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "email": email,
        "image": image,
    };
}
