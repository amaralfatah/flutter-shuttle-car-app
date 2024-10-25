import 'dart:convert';

VehicleRiderByUuidResponseModel vehicleRiderByUuidResponseModelFromJson(
        String str) =>
    VehicleRiderByUuidResponseModel.fromJson(json.decode(str));

String vehicleRiderByUuidResponseModelToJson(
        VehicleRiderByUuidResponseModel data) =>
    json.encode(data.toJson());

class VehicleRiderByUuidResponseModel {
  final int status;
  final int count;
  final int totalCount;
  final Data data;

  VehicleRiderByUuidResponseModel({
    required this.status,
    required this.count,
    required this.totalCount,
    required this.data,
  });

  factory VehicleRiderByUuidResponseModel.fromJson(Map<String, dynamic> json) =>
      VehicleRiderByUuidResponseModel(
        status: json["status"] ?? 0,
        count: json["count"] ?? 0,
        totalCount: json["totalCount"] ?? 0,
        data: Data.fromJson(json["data"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "count": count,
        "totalCount": totalCount,
        "data": data.toJson(),
      };
}

class Data {
  final String uuid;
  final Vehicles vehicles;
  final Users users;

  Data({
    required this.uuid,
    required this.vehicles,
    required this.users,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        uuid: json["uuid"] ?? "",
        vehicles: Vehicles.fromJson(json["vehicles"] ?? {}),
        users: Users.fromJson(json["users"] ?? {}),
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "vehicles": vehicles.toJson(),
        "users": users.toJson(),
      };
}

class Vehicles {
  final String uuid;
  final String name;
  final String type;
  final String plate;
  final int capacity;
  final String latitude;
  final String longitude;
  final DateTime lastSeen;
  final String status;

  Vehicles({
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

  factory Vehicles.fromJson(Map<String, dynamic> json) => Vehicles(
        uuid: json["uuid"] ?? "",
        name: json["name"] ?? "",
        type: json["type"] ?? "",
        plate: json["plate"] ?? "",
        capacity: json["capacity"] ?? 0,
        latitude: json["latitude"] ?? "0",
        longitude: json["longitude"] ?? "0",
        lastSeen: DateTime.tryParse(json["last_seen"] ?? "") ?? DateTime.now(),
        status: json["status"] ?? "",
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

class Users {
  final String uuid;
  final String name;
  final String email;
  final String phone;
  final String gender;
  final String? photo;
  final String role;

  Users({
    required this.uuid,
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    this.photo,
    required this.role,
  });

  factory Users.fromJson(Map<String, dynamic> json) => Users(
        uuid: json["uuid"] ?? "",
        name: json["name"] ?? "",
        email: json["email"] ?? "",
        phone: json["phone"] ?? "",
        gender: json["gender"] ?? "",
        photo: json["photo"] ?? "",
        role: json["role"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
        "email": email,
        "phone": phone,
        "gender": gender,
        "photo": photo,
        "role": role,
      };
}
