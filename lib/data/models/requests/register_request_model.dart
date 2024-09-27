import 'package:meta/meta.dart';
import 'dart:convert';

class RegisterRequestModel {
  final int officeId;
  final String name;
  final String email;
  final String password;
  final String phone;
  final int gender;
  final int role;

  RegisterRequestModel({
    required this.officeId,
    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.gender,
    required this.role,
  });

  factory RegisterRequestModel.fromJson(String str) =>
      RegisterRequestModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory RegisterRequestModel.fromMap(Map<String, dynamic> json) =>
      RegisterRequestModel(
        officeId: json["officeId"],
        name: json["name"],
        email: json["email"],
        password: json["password"],
        phone: json["phone"],
        gender: json["gender"],
        role: json["role"],
      );

  Map<String, dynamic> toMap() => {
        "officeId": officeId,
        "name": name,
        "email": email,
        "password": password,
        "phone": phone,
        "gender": gender,
        "role": role,
      };
}
