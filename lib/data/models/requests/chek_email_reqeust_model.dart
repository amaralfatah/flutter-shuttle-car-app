import 'dart:convert';

ChekEmailRequestModel ChekEmailRequestModelFromJson(String str) =>
    ChekEmailRequestModel.fromJson(json.decode(str));

String ChekEmailRequestModelToJson(ChekEmailRequestModel data) =>
    json.encode(data.toJson());

class ChekEmailRequestModel {
  final String email;

  ChekEmailRequestModel({
    required this.email,
  });

  factory ChekEmailRequestModel.fromJson(Map<String, dynamic> json) =>
      ChekEmailRequestModel(
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
      };
}
