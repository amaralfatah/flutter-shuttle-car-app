import 'dart:convert';

VehiclesResponseModel vehiclesResponseModelFromJson(String str) =>
    VehiclesResponseModel.fromJson(json.decode(str));

String vehiclesResponseModelToJson(VehiclesResponseModel data) =>
    json.encode(data.toJson());

class VehiclesResponseModel {
  final String message;
  final int status;

  VehiclesResponseModel({
    required this.message,
    required this.status,
  });

  factory VehiclesResponseModel.fromJson(Map<String, dynamic> json) =>
      VehiclesResponseModel(
        message: json["message"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "status": status,
      };
}
