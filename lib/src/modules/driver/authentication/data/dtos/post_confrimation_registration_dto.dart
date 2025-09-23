// To parse this JSON data, do
//
//     final postConfirmRegistrationModel = postConfirmRegistrationModelFromJson(jsonString);

import 'dart:convert';

PostConfirmRegistrationModel postConfirmRegistrationModelFromJson(String str) => PostConfirmRegistrationModel.fromJson(json.decode(str));

String postConfirmRegistrationModelToJson(PostConfirmRegistrationModel data) => json.encode(data.toJson());

class PostConfirmRegistrationModel {
    bool? success;
    String? message;
    List<dynamic>? data;

    PostConfirmRegistrationModel({
        this.success,
        this.message,
        this.data,
    });

    factory PostConfirmRegistrationModel.fromJson(Map<String, dynamic> json) => PostConfirmRegistrationModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<dynamic>.from(json["data"]!.map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x)),
    };
}
