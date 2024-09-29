import 'dart:convert';

class LogInResponseModel {
  final int status;
  final String message;
  final String? role; // Opsional
  final String? token; // Opsional

  LogInResponseModel({
    required this.status,
    required this.message,
    this.role, // Opsional
    this.token, // Opsional
  });

  factory LogInResponseModel.fromJson(String str) =>
      LogInResponseModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory LogInResponseModel.fromMap(Map<String, dynamic> json) {
    return LogInResponseModel(
      status: json["status"],
      message: json["message"],
      role: json.containsKey("role") ? json["role"] : null,
      token: json.containsKey("token") ? json["token"] : null,
    );
  }

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> data = {
      "status": status,
      "message": message,
    };
    if (role != null) data["role"] = role;
    if (token != null) data["token"] = token;
    return data;
  }
}
