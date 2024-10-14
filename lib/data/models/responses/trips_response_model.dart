import 'package:meta/meta.dart';
import 'dart:convert';

// Fungsi untuk mem-parsing data JSON
TripsResponseModel tripsResponseModelFromJson(String str) =>
    TripsResponseModel.fromJson(json.decode(str));

// Fungsi untuk mengubah model ke JSON
String tripsResponseModelToJson(TripsResponseModel data) =>
    json.encode(data.toJson());

class TripsResponseModel {
  final int status;
  final int count;
  final int totalCount;
  final List<Response> response;

  TripsResponseModel({
    required this.status,
    required this.count,
    required this.totalCount,
    required this.response,
  });

  factory TripsResponseModel.fromJson(Map<String, dynamic> json) =>
      TripsResponseModel(
        status: json["status"],
        count: json["count"],
        totalCount: json["totalCount"],
        response: List<Response>.from(
            json["response"].map((x) => Response.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "count": count,
        "totalCount": totalCount,
        "response": List<dynamic>.from(response.map((x) => x.toJson())),
      };
}

class Response {
  final String uuid;
  final DateTime date;
  final String originName;
  final String originLat;
  final String originLong;
  final String destName;
  final String destLat;
  final String destLong;
  final String status;
  final List<DestinationRider> destinationRider;
  final List<PickupPoint> pickupPoints;

  Response({
    required this.uuid,
    required this.date,
    required this.originName,
    required this.originLat,
    required this.originLong,
    required this.destName,
    required this.destLat,
    required this.destLong,
    required this.status,
    List<DestinationRider>? destinationRider, // Menjadikan ini opsional
    List<PickupPoint>? pickupPoints, // Menjadikan ini opsional
  })  : destinationRider = destinationRider ??
            [], // Inisialisasi dengan array kosong jika null
        pickupPoints =
            pickupPoints ?? []; // Inisialisasi dengan array kosong jika null

  factory Response.fromJson(Map<String, dynamic> json) => Response(
        uuid: json["uuid"],
        date: DateTime.parse(json["date"]),
        originName: json["origin_name"],
        originLat: json["origin_lat"],
        originLong: json["origin_long"],
        destName: json["dest_name"],
        destLat: json["dest_lat"],
        destLong: json["dest_long"],
        status: json["status"],
        destinationRider: List<DestinationRider>.from(
            (json["destination_rider"] as List<dynamic>?)
                    ?.map((x) => DestinationRider.fromJson(x)) ??
                [] // Menangani nilai null
            ),
        pickupPoints: List<PickupPoint>.from(
            (json["pickup_points"] as List<dynamic>?)
                    ?.map((x) => PickupPoint.fromJson(x)) ??
                [] // Menangani nilai null
            ),
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "date": date.toIso8601String(),
        "origin_name": originName,
        "origin_lat": originLat,
        "origin_long": originLong,
        "dest_name": destName,
        "dest_lat": destLat,
        "dest_long": destLong,
        "status": status,
        "destination_rider":
            List<dynamic>.from(destinationRider.map((x) => x.toJson())),
        "pickup_points":
            List<dynamic>.from(pickupPoints.map((x) => x.toJson())),
      };
}

class DestinationRider {
  final String destinationRiderUuid;
  final VehiclesRider vehiclesRider;

  DestinationRider({
    required this.destinationRiderUuid,
    required this.vehiclesRider,
  });

  factory DestinationRider.fromJson(Map<String, dynamic> json) =>
      DestinationRider(
        destinationRiderUuid: json["destination_rider_uuid"],
        vehiclesRider: VehiclesRider.fromJson(json["vehicles_rider"]),
      );

  Map<String, dynamic> toJson() => {
        "destination_rider_uuid": destinationRiderUuid,
        "vehicles_rider": vehiclesRider.toJson(),
      };
}

class VehiclesRider {
  final String vehicleRiderUuid;
  final Vehicles vehicles;

  VehiclesRider({
    required this.vehicleRiderUuid,
    required this.vehicles,
  });

  factory VehiclesRider.fromJson(Map<String, dynamic> json) => VehiclesRider(
        vehicleRiderUuid: json["vehicle_rider_uuid"],
        vehicles: Vehicles.fromJson(json["vehicles"]),
      );

  Map<String, dynamic> toJson() => {
        "vehicle_rider_uuid": vehicleRiderUuid,
        "vehicles": vehicles.toJson(),
      };
}

class Vehicles {
  final String uuid;
  final String name;
  final String type;
  final String plate;
  final String latitude;
  final String longitude;
  final DateTime lastSeen;
  final String status;
  final Driver driver;

  Vehicles({
    required this.uuid,
    required this.name,
    required this.type,
    required this.plate,
    required this.latitude,
    required this.longitude,
    required this.lastSeen,
    required this.status,
    required this.driver,
  });

  factory Vehicles.fromJson(Map<String, dynamic> json) => Vehicles(
        uuid: json["uuid"],
        name: json["name"],
        type: json["type"],
        plate: json["plate"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        lastSeen: DateTime.parse(json["last_seen"]),
        status: json["status"],
        driver: Driver.fromJson(json["driver"]),
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name": name,
        "type": type,
        "plate": plate,
        "latitude": latitude,
        "longitude": longitude,
        "last_seen": lastSeen.toIso8601String(),
        "status": status,
        "driver": driver.toJson(),
      };
}

class Driver {
  final String uuid;
  final String nik;
  final String name;
  final String email;
  final String? birthDate; // Menjadikan ini opsional
  final String role;
  final String? photo; // Menjadikan ini opsional

  Driver({
    required this.uuid,
    required this.nik,
    required this.name,
    required this.email,
    this.birthDate,
    required this.role,
    this.photo,
  });

  factory Driver.fromJson(Map<String, dynamic> json) => Driver(
        uuid: json["uuid"],
        nik: json["nik"],
        name: json["name"],
        email: json["email"],
        birthDate: json["birth_date"],
        role: json["role"],
        photo: json["photo"],
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "nik": nik,
        "name": name,
        "email": email,
        "birth_date": birthDate,
        "role": role,
        "photo": photo,
      };
}

class PickupPoint {
  final String uuid;
  final String nameLocation;
  final String latitude;
  final String longitude;

  PickupPoint({
    required this.uuid,
    required this.nameLocation,
    required this.latitude,
    required this.longitude,
  });

  factory PickupPoint.fromJson(Map<String, dynamic> json) => PickupPoint(
        uuid: json["uuid"],
        nameLocation: json["name_location"],
        latitude: json["latitude"],
        longitude: json["longitude"],
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name_location": nameLocation,
        "latitude": latitude,
        "longitude": longitude,
      };
}
