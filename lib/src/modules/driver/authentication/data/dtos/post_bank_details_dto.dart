// To parse this JSON data, do
//
//     final postBankModel = postBankModelFromJson(jsonString);

import 'dart:convert';

PostBankModel postBankModelFromJson(String str) => PostBankModel.fromJson(json.decode(str));

String postBankModelToJson(PostBankModel data) => json.encode(data.toJson());

class PostBankModel {
    bool? success;
    String? message;
    List<dynamic>? data;

    PostBankModel({
        this.success,
        this.message,
        this.data,
    });

    factory PostBankModel.fromJson(Map<String, dynamic> json) => PostBankModel(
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
