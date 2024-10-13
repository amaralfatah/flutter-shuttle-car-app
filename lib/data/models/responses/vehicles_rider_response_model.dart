import 'dart:convert';

VehiclesRiderResponseModel vehiclesRiderResponseModelFromJson(String str) =>
    VehiclesRiderResponseModel.fromJson(json.decode(str));

String vehiclesRiderResponseModelToJson(VehiclesRiderResponseModel data) =>
    json.encode(data.toJson());

class VehiclesRiderResponseModel {
  final String message;
  final int status;

  VehiclesRiderResponseModel({
    required this.message,
    required this.status,
  });

  factory VehiclesRiderResponseModel.fromJson(Map<String, dynamic> json) =>
      VehiclesRiderResponseModel(
        message: json["message"],
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "status": status,
      };
}
