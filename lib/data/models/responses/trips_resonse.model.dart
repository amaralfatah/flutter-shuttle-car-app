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

  factory TripsResponseModel.fromJson(Map<String, dynamic> json) {
    return TripsResponseModel(
      status: json['status'],
      count: json['count'],
      totalCount: json['totalCount'],
      response: (json['response'] as List<dynamic>)
          .map((item) => Response.fromJson(item))
          .toList(),
    );
  }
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
    required this.destinationRider,
    required this.pickupPoints,
  });

  factory Response.fromJson(Map<String, dynamic> json) {
    return Response(
      uuid: json['uuid'],
      date: DateTime.parse(json['date']),
      originName: json['origin_name'],
      originLat: json['origin_lat'],
      originLong: json['origin_long'],
      destName: json['dest_name'],
      destLat: json['dest_lat'],
      destLong: json['dest_long'],
      status: json['status'],
      destinationRider: (json['destination_rider'] as List<dynamic>?)
              ?.map((item) => DestinationRider.fromJson(item))
              .toList() ??
          [],
      pickupPoints: (json['pickup_points'] as List<dynamic>?)
              ?.map((item) => PickupPoint.fromJson(item))
              .toList() ??
          [],
    );
  }
}

class DestinationRider {
  final String destinationRiderUuid;
  final Vehicles vehicles;

  DestinationRider({
    required this.destinationRiderUuid,
    required this.vehicles,
  });

  factory DestinationRider.fromJson(Map<String, dynamic> json) {
    return DestinationRider(
      destinationRiderUuid: json['destination_rider_uuid'],
      vehicles: Vehicles.fromJson(json['vehicles']),
    );
  }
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

  factory Vehicles.fromJson(Map<String, dynamic> json) {
    return Vehicles(
      uuid: json['uuid'],
      name: json['name'],
      type: json['type'],
      plate: json['plate'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      lastSeen: DateTime.parse(json['last_seen']),
      status: json['status'],
      driver: Driver.fromJson(json['driver']),
    );
  }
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

  factory Driver.fromJson(Map<String, dynamic> json) {
    return Driver(
      uuid: json['uuid'],
      nik: json['nik'],
      name: json['name'],
      email: json['email'],
      birthDate: json['birth_date'],
      role: json['role'],
      photo: json['photo'],
    );
  }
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

  factory PickupPoint.fromJson(Map<String, dynamic> json) {
    return PickupPoint(
      uuid: json['uuid'],
      nameLocation: json['name_location'],
      latitude: json['latitude'],
      longitude: json['longitude'],
    );
  }
}
