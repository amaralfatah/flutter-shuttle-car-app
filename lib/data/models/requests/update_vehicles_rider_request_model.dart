import 'dart:convert';

UpdateVehiclesRiderRequestModel updateVehiclesRiderRequestModelFromJson(
        String str) =>
    UpdateVehiclesRiderRequestModel.fromJson(json.decode(str));

String updateVehiclesRiderRequestModelToJson(
        UpdateVehiclesRiderRequestModel data) =>
    json.encode(data.toJson());

class UpdateVehiclesRiderRequestModel {
  final Vehicle vehicles; // Menggunakan Vehicle bukan Vehicles
  final Users users;

  UpdateVehiclesRiderRequestModel({
    required this.vehicles,
    required this.users,
  });

  factory UpdateVehiclesRiderRequestModel.fromJson(Map<String, dynamic> json) =>
      UpdateVehiclesRiderRequestModel(
        vehicles: Vehicle.fromJson(json["vehicles"]),
        users: Users.fromJson(json["users"]),
      );

  Map<String, dynamic> toJson() => {
        "vehicles": vehicles.toJson(),
        "users": users.toJson(),
      };
}

class Users {
  final String uuid;
  final int role;

  Users({
    required this.uuid,
    required this.role,
  });

  factory Users.fromJson(Map<String, dynamic> json) => Users(
        uuid: json["uuid"],
        role: json["role"],
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "role": role,
      };
}

class Vehicle {
  final String uuid;
  final String name;
  final String type;
  final String plate;
  final int capacity;
  final String latitude;
  final String longitude;
  final DateTime lastSeen;
  final int status;

  Vehicle({
    required this.uuid,
    required this.name,
    required this.type,
    required this.plate,
    required this.capacity,
    required this.latitude,
    required this.longitude,
    required this.lastSeen,
    required this.status,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) => Vehicle(
        uuid: json["uuid"],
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
        "uuid": uuid,
        "name": name,
        "type": type,
        "plate": plate,
        "capacity": capacity,
        "latitude": latitude,
        "longitude": longitude,
        "last_seen": lastSeen.toIso8601String(),
        "status": status,
      };
}
