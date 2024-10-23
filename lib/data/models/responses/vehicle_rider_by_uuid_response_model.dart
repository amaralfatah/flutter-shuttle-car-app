import 'dart:convert';

// vehicle_rider_by_uuid_response_model.dart
class VehicleRiderByUuidResponseModel {
  final int status;
  final String message;
  final int count;
  final int totalCount;
  final List<VehicleRiderData> data;

  VehicleRiderByUuidResponseModel({
    required this.status,
    required this.message,
    required this.count,
    required this.totalCount,
    required this.data,
  });

  factory VehicleRiderByUuidResponseModel.fromJson(Map<String, dynamic> json) =>
      VehicleRiderByUuidResponseModel(
        status: json["status"] ?? 0,
        message: json["message"] ?? "",
        count: json["count"] ?? 0,
        totalCount: json["totalCount"] ?? 0,
        data: List<VehicleRiderData>.from(
            json["data"]?.map((x) => VehicleRiderData.fromJson(x)) ?? []),
      );
}

class VehicleRiderData {
  final String uuid;
  final VehicleData vehicles;

  VehicleRiderData({
    required this.uuid,
    required this.vehicles,
  });

  factory VehicleRiderData.fromJson(Map<String, dynamic> json) => VehicleRiderData(
        uuid: json["uuid"] ?? "",
        vehicles: VehicleData.fromJson(json["vehicles"] ?? {}),
      );
}

class VehicleData {
  final String uuid;
  final String name;
  final String type;
  final String plate;
  final int capacity;
  final String latitude;
  final String longitude;
  final DateTime lastSeen;
  final String status;
  final UserData users;

  VehicleData({
    required this.uuid,
    required this.name,
    required this.type,
    required this.plate,
    required this.capacity,
    required this.latitude,
    required this.longitude,
    required this.lastSeen,
    required this.status,
    required this.users,
  });

  factory VehicleData.fromJson(Map<String, dynamic> json) => VehicleData(
        uuid: json["uuid"] ?? "",
        name: json["name"] ?? "",
        type: json["type"] ?? "",
        plate: json["plate"] ?? "",
        capacity: json["capacity"] ?? 0,
        latitude: json["latitude"] ?? "0",
        longitude: json["longitude"] ?? "0",
        lastSeen: DateTime.tryParse(json["last_seen"] ?? "") ?? DateTime.now(),
        status: json["status"] ?? "",
        users: UserData.fromJson(json["users"] ?? {}),
      );
}

class UserData {
  final String uuid;
  final String name;
  final String email;
  final String phone;
  final String gender;
  final String? photo;
  final String role;

  UserData({
    required this.uuid,
    required this.name,
    required this.email,
    required this.phone,
    required this.gender,
    this.photo,
    required this.role,
  });

  factory UserData.fromJson(Map<String, dynamic> json) => UserData(
        uuid: json["uuid"] ?? "",
        name: json["name"] ?? "",
        email: json["email"] ?? "",
        phone: json["phone"] ?? "",
        gender: json["gender"] ?? "",
        photo: json["photo"],
        role: json["role"] ?? "",
      );
}