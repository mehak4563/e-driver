// // To parse this JSON data, do
// //
// //     final userModel = userModelFromJson(jsonString);
// import 'dart:convert';

// UserModel userModelFromJson(String str) => UserModel.fromJson(json.decode(str));
// String userModelToJson(UserModel data) => json.encode(data.toJson());

// class UserModel {
//   final String email;
//   final String fullname;
//   final String phoneNo;
//   final String profileImage;
//   final String role;
//   final String token;
//   final String uid;
//   final bool isRegistrationComplete;

//   UserModel({
//     required this.email,
//     required this.fullname,
//     required this.phoneNo,
//     required this.profileImage,
//     required this.role,
//     required this.token,
//     required this.uid,
//     this.isRegistrationComplete = false,
//   });

//   Map<String, dynamic> toJson() {
//     return {
//       'email': email,
//       'fullname': fullname,
//       'phoneNo': phoneNo,
//       'profileImage': profileImage,
//       'role': role,
//       'token': token,
//       'uid': uid,
//       'isRegistrationComplete': isRegistrationComplete,
//     };
//   }

//   factory UserModel.fromJson(Map<String, dynamic> json) {
//     return UserModel(
//       email: json['email'] ?? '',
//       fullname: json['fullname'] ?? '',
//       phoneNo: json['phoneNo'] ?? '',
//       profileImage: json['profileImage'] ?? '',
//       role: json['role'] ?? '',
//       token: json['token'] ?? '',
//       uid: json['uid'] ?? '',
//       isRegistrationComplete: json['isRegistrationComplete'] ?? false,
//     );
//   }
// }
