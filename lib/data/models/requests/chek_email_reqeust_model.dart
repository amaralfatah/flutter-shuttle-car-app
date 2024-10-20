import 'dart:convert';

ChekEmailRequestseModel chekEmailRequestseModelFromJson(String str) =>
    ChekEmailRequestseModel.fromJson(json.decode(str));

String chekEmailRequestseModelToJson(ChekEmailRequestseModel data) =>
    json.encode(data.toJson());

class ChekEmailRequestseModel {
  final String email;

  ChekEmailRequestseModel({
    required this.email,
  });

  factory ChekEmailRequestseModel.fromJson(Map<String, dynamic> json) =>
      ChekEmailRequestseModel(
        email: json["email"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
      };
}
