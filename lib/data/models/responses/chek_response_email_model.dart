import 'dart:convert';

ChekEmailResponseModel chekEmailResponseModelFromJson(String str) =>
    ChekEmailResponseModel.fromJson(json.decode(str));

String chekEmailResponseModelToJson(ChekEmailResponseModel data) =>
    json.encode(data.toJson());

class ChekEmailResponseModel {
  final int status;
  final String message;
  final String? otp; // Nullable otp

  ChekEmailResponseModel({
    required this.status,
    required this.message,
    this.otp, // Nullable field
  });

  factory ChekEmailResponseModel.fromJson(Map<String, dynamic> json) =>
      ChekEmailResponseModel(
        status: json["status"],
        message: json["message"],
        otp: json.containsKey("OTP")
            ? json["OTP"]
            : null, // Only parse OTP if exists
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        if (otp != null) "OTP": otp, // Only include OTP if it's not null
      };
}
