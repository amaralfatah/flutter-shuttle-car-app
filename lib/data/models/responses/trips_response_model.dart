import 'package:meta/meta.dart';
import 'dart:convert';

TripsResponseModel tripsResponseModelFromJson(String str) =>
    TripsResponseModel.fromJson(json.decode(str));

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
        status: json["status"] ?? 0,
        count: json["count"] ?? 0,
        totalCount: json["totalCount"] ?? 0,
        response: List<Response>.from(
            json["response"]?.map((x) => Response.fromJson(x)) ?? []),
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
    List<DestinationRider>? destinationRider,
    List<PickupPoint>? pickupPoints,
  })  : destinationRider = destinationRider ?? [],
        pickupPoints = pickupPoints ?? [];

  factory Response.fromJson(Map<String, dynamic> json) => Response(
        uuid: json["uuid"]?.toString() ?? 'no uuid',
        date:
            DateTime.tryParse(json["date"]?.toString() ?? '') ?? DateTime(1970),
        originName: json["origin_name"]?.toString() ?? 'no origin name',
        originLat: json["origin_lat"]?.toString() ?? 'no latitude',
        originLong: json["origin_long"]?.toString() ?? 'no longitude',
        destName: json["dest_name"]?.toString() ?? 'no destination name',
        destLat: json["dest_lat"]?.toString() ?? 'no dest latitude',
        destLong: json["dest_long"]?.toString() ?? 'no dest longitude',
        status: json["status"]?.toString() ?? 'no status',
        destinationRider: List<DestinationRider>.from(json["destination_rider"]
                ?.map((x) => DestinationRider.fromJson(x)) ??
            []),
        pickupPoints: List<PickupPoint>.from(
            json["pickup_points"]?.map((x) => PickupPoint.fromJson(x)) ?? []),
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
        destinationRiderUuid: json["destination_rider_uuid"]?.toString() ??
            'no destination rider uuid',
        vehiclesRider: VehiclesRider.fromJson(json["vehicles_rider"] ?? {}),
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
        vehicleRiderUuid:
            json["vehicle_rider_uuid"]?.toString() ?? 'no vehicle rider uuid',
        vehicles: Vehicles.fromJson(json["vehicles"] ?? {}),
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
        uuid: json["uuid"]?.toString() ?? 'no vehicle uuid',
        name: json["name"]?.toString() ?? 'no name',
        type: json["type"]?.toString() ?? 'no type',
        plate: json["plate"]?.toString() ?? 'no plate',
        latitude: json["latitude"]?.toString() ?? 'no latitude',
        longitude: json["longitude"]?.toString() ?? 'no longitude',
        lastSeen: DateTime.tryParse(json["last_seen"]?.toString() ?? '') ??
            DateTime(1970),
        status: json["status"]?.toString() ?? 'no status',
        driver: Driver.fromJson(json["driver"] ?? {}),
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
  final String? birthDate;
  final String role;
  final String? photo;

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
        uuid: json["uuid"]?.toString() ?? 'no uuid',
        nik: json["nik"]?.toString() ?? 'no nik',
        name: json["name"]?.toString() ?? 'no name',
        email: json["email"]?.toString() ?? 'no email',
        birthDate: json["birth_date"]?.toString(),
        role: json["role"]?.toString() ?? 'no role',
        photo: json["photo"]?.toString(),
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
        uuid: json["uuid"]?.toString() ?? 'no uuid',
        nameLocation: json["name_location"]?.toString() ?? 'no name location',
        latitude: json["latitude"]?.toString() ?? 'no latitude',
        longitude: json["longitude"]?.toString() ?? 'no longitude',
      );

  Map<String, dynamic> toJson() => {
        "uuid": uuid,
        "name_location": nameLocation,
        "latitude": latitude,
        "longitude": longitude,
      };
}
