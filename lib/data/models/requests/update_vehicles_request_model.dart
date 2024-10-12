import 'dart:convert';

UpdateVehiclesRequestModel updateVehiclesRequestModelFromJson(String str) =>
    UpdateVehiclesRequestModel.fromJson(json.decode(str));

String updateVehiclesRequestModelToJson(UpdateVehiclesRequestModel data) =>
    json.encode(data.toJson());

class UpdateVehiclesRequestModel {
  final String name;
  final String type;
  final String plate;
  final int capacity;
  final String latitude;
  final String longitude;
  final DateTime lastSeen;
  final int status;

  UpdateVehiclesRequestModel({
    required this.name,
    required this.type,
    required this.plate,
    required this.capacity,
    required this.latitude,
    required this.longitude,
    required this.lastSeen,
    required this.status,
  });

  factory UpdateVehiclesRequestModel.fromJson(Map<String, dynamic> json) =>
      UpdateVehiclesRequestModel(
        name: json["name"],
        type: json["type"],
        plate: json["plate"],
        capacity: json["capacity"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        lastSeen: DateTime.parse(json["last_seen"]),
        status: json["status"],
      );

  Map<String, dynamic> toJson() => {
        "name": name,
        "type": type,
        "plate": plate,
        "capacity": capacity,
        "latitude": latitude,
        "longitude": longitude,
        "last_seen": lastSeen.toIso8601String(),
        "status": status,
      };

  factory UpdateVehiclesRequestModel.create({
    required String name,
    required String type,
    required String plate,
    required int capacity,
    required String latitude,
    required String longitude,
    required int status,
  }) =>
      UpdateVehiclesRequestModel(
        name: name,
        type: type,
        plate: plate,
        capacity: capacity,
        latitude: latitude,
        longitude: longitude,
        lastSeen: DateTime.now(), // Menggunakan waktu saat ini
        status: status,
      );
}
