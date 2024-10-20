import 'dart:convert';

ChangePasswordRequestModel changePasswordRequestModelFromJson(String str) =>
    ChangePasswordRequestModel.fromJson(json.decode(str));

String changePasswordRequestModelToJson(ChangePasswordRequestModel data) =>
    json.encode(data.toJson());

class ChangePasswordRequestModel {
  final String password;
  final String otp;

  ChangePasswordRequestModel({
    required this.password,
    required this.otp,
  });

  factory ChangePasswordRequestModel.fromJson(Map<String, dynamic> json) =>
      ChangePasswordRequestModel(
        password: json["password"],
        otp: json["otp"],
      );

  Map<String, dynamic> toJson() => {
        "password": password,
        "otp": otp,
      };
}
