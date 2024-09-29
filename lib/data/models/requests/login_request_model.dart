import 'dart:convert';

class LogInRequestModel {
  final String email;
  final String password;

  LogInRequestModel({
    required this.email,
    required this.password,
  });

  factory LogInRequestModel.fromJson(String str) =>
      LogInRequestModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory LogInRequestModel.fromMap(Map<String, dynamic> json) =>
      LogInRequestModel(
        email: json["email"],
        password: json["password"],
      );

  Map<String, dynamic> toMap() => {
        "email": email,
        "password": password,
      };
}
