import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:shuttle_car/data/models/requests/update_vehicles_rider_request_model.dart';
import 'package:shuttle_car/data/models/responses/trips_response_by_uuid.dart';
import 'package:shuttle_car/presentation/driver/map/bloc/vehicles/vehicles_rider_bloc.dart';
import '../../../auth/bloc/tripsByUuid/trips_by_uuid_bloc.dart';
import '../bloc/vehicleRiderByUuId/vehicle_rider_by_uuid_bloc.dart';

class MapDriverScreen extends StatefulWidget {
  final String uuidTrips;

  const MapDriverScreen({super.key, required this.uuidTrips});

  @override
  State<MapDriverScreen> createState() => _MapDriverScreenState();
}

class _MapDriverScreenState extends State<MapDriverScreen> {
  LatLng? myPoint;
  LatLng? startLocation;
  LatLng? endLocation;
  List<LatLng> points = [];
  List<Marker> markers = [];
  final MapController mapController = MapController();
  double zoomLevel = 10;
  double? bearing = 0.0;
  StreamSubscription<Position>? positionStream;

  @override
  void initState() {
    super.initState();
    // Initialize myPoint with a default location
    myPoint = const LatLng(-6.2088, 106.8456); // Default to Jakarta coordinates
    _startPositionStream();

    context
        .read<TripsByUuidBloc>()
        .add(TripsByUuIdEvent.fetchTripsByUuid(widget.uuidTrips));
    context
        .read<VehicleRiderByUuidBloc>()
        .add(const VehicleRiderByUuidEvent.fetchVehicleRiderByUuid());
  }

  void _startPositionStream() async {
    // Request location permission first
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Handle when permission is denied
        return;
      }
    }

    // Get initial position
    try {
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);
      setState(() {
        myPoint = LatLng(position.latitude, position.longitude);
        bearing = position.heading;
        // Rebuild markers when position updates
        final tripState = context.read<TripsByUuidBloc>().state;
        tripState.whenOrNull(
          success: (trips) {
            markers = _setMarkers(trips);
          },
        );
      });
    } catch (e) {
      print("Error getting initial position: $e");
    }

    // Start position stream
    positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).listen((Position position) {
      setState(() {
        myPoint = LatLng(position.latitude, position.longitude);
        bearing = position.heading;
        // Rebuild markers when position updates
        final tripState = context.read<TripsByUuidBloc>().state;
        tripState.whenOrNull(
          success: (trips) {
            markers = _setMarkers(trips);
          },
        );
      });
      _sendLocationUpdate();
    });
  }

  Future<void> _sendLocationUpdate() async {
    if (myPoint == null) return;

    double latitudeValue = myPoint!.latitude;
    double longitudeValue = myPoint!.longitude;

    String formattedLatitude = latitudeValue.toStringAsFixed(10);
    String formattedLongitude = longitudeValue.toStringAsFixed(10);

    final vehicleRiderByUuidState =
        context.read<VehicleRiderByUuidBloc>().state;

    vehicleRiderByUuidState.when(
      initial: () {},
      loading: () {},
      success: (response) {
        // Make sure there's data in the list
        if (response.data.isNotEmpty) {
          final vehicleData = response.data[0]; // Get first vehicle data

          final updateData = UpdateVehiclesRiderRequestModel(
            vehicles: Vehicle(
              uuid: vehicleData.vehicles.uuid,
              name: vehicleData.vehicles.name,
              type: vehicleData.vehicles.type,
              plate: vehicleData.vehicles.plate,
              capacity: vehicleData.vehicles.capacity,
              latitude: formattedLatitude,
              longitude: formattedLongitude,
              lastSeen: DateTime.now(),
              status: 3,
            ),
            users: Users(
              uuid: vehicleData.vehicles.users.uuid,
              role: 3,
            ),
          );

          context.read<VehiclesRiderBloc>().add(
                VehiclesRiderEvent.updateVehiclesRider(
                  data: updateData,
                  vehicleRiderUuId: vehicleData.uuid,
                ),
              );
        }
      },
      error: (message) {
        print("Error saat fetch data kendaraan: $message");
      },
    );
  }

  Future<void> _fetchRoute(LatLng? start, LatLng? end) async {
    final String url =
        'http://router.project-osrm.org/route/v1/driving/${start?.longitude},${start?.latitude};${end?.longitude},${end?.latitude}?steps=true&annotations=true&geometries=geojson&overview=full';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      points = await compute<Map<String, dynamic>, List<LatLng>>(
          _parseRoute, data); // Pindahkan parsing ke isolate
      setState(() {});
    } else {
      throw Exception('Failed to load route');
    }
  }

  static List<LatLng> _parseRoute(Map<String, dynamic> data) {
    final List<dynamic> coordinates =
        data['routes'][0]['geometry']['coordinates'];
    return coordinates.map((coord) => LatLng(coord[1], coord[0])).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TripsByUuidBloc, TripsByUuIdState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: Text('Initial state')),
            loading: () => const Center(child: CircularProgressIndicator()),
            success: (trips) {
              // Safely parse coordinates with null checking
              try {
                startLocation = LatLng(
                  double.parse(trips.response[0].originLat),
                  double.parse(trips.response[0].originLong),
                );
                endLocation = LatLng(
                  double.parse(trips.response[0].destLat),
                  double.parse(trips.response[0].destLong),
                );
              } catch (e) {
                print("Error parsing coordinates: $e");
              }

              markers = _setMarkers(trips);

              if (startLocation != null &&
                  endLocation != null &&
                  points.isEmpty) {
                _fetchRoute(startLocation!, endLocation!);
              }

              return Stack(
                children: [
                  if (myPoint != null) // Add null check here
                    RepaintBoundary(
                      child: FlutterMap(
                        mapController: mapController,
                        options: MapOptions(
                          initialCenter: myPoint!,
                          minZoom: zoomLevel,
                        ),
                        children: [
                          TileLayer(
                            urlTemplate:
                                "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                            userAgentPackageName:
                                'dev.fleaflet.flutter_map.example',
                          ),
                          PolylineLayer(
                            polylines: [
                              Polyline(
                                points: points,
                                color: Colors.blue,
                                strokeWidth: 5,
                              ),
                            ],
                          ),
                          MarkerLayer(markers: markers),
                        ],
                      ),
                    )
                  else
                    const Center(child: CircularProgressIndicator()),
                ],
              );
            },
            error: (message) => Center(child: Text('Error: $message')),
          );
        },
      ),
      floatingActionButton: myPoint != null ? _buildZoomButtons() : null,
    );
  }

  List<Marker> _setMarkers(TripsByUuidResponseModel trips) {
    List<Marker> markers = [];

    // Add current location marker (menggunakan icon bus)
    if (myPoint != null) {
      markers.add(
        Marker(
          point: myPoint!,
          width: 40,
          height: 40,
          child: Transform.rotate(
            angle: (bearing ?? 0) * (3.14159 / 180),
            child: Image.asset(
              'assets/images/bus.png',
              width: 40,
              height: 40,
            ),
          ),
        ),
      );
    }

    // Add markers for start location
    if (startLocation != null) {
      markers.add(
        Marker(
          point: startLocation!,
          width: 150,
          height: 150,
          child: Container(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on,
                  color: Colors.green,
                  size: 45,
                ),
                Container(
                  width: 13,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 70),
              ],
            ),
          ),
        ),
      );
    }

    // Add markers for end location
    if (endLocation != null) {
      markers.add(
        Marker(
          point: endLocation!,
          width: 150,
          height: 150,
          child: Container(
            alignment: Alignment.bottomCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 45,
                ),
                Container(
                  width: 13,
                  height: 14,
                  decoration: BoxDecoration(
                    color: Colors.amber,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 70),
              ],
            ),
          ),
        ),
      );
    }

    // Add markers for other drivers
    for (var vehicleRiders in trips.response[0].destinationRider) {
      try {
        final latitude = double.parse(vehicleRiders.vehiclesRider.vehicles.latitude);
        final longitude = double.parse(vehicleRiders.vehiclesRider.vehicles.longitude);

        markers.add(
          Marker(
            point: LatLng(latitude, longitude),
            width: 40,
            height: 40,
            child: Transform.rotate(
              angle: (bearing ?? 0) * (3.14159 / 180),
              child: Image.asset(
                'assets/images/bus.png',
                width: 40,
                height: 40,
              ),
            ),
          ),
        );
      } catch (e) {
        print("Error adding vehicle marker: $e");
      }
    }

    // Add markers for pickup points
    for (var pickUpPoint in trips.response[0].pickupPoints) {
      try {
        final latitude = double.parse(pickUpPoint.latitude);
        final longitude = double.parse(pickUpPoint.longitude);

        markers.add(
          Marker(
            point: LatLng(latitude, longitude),
            width: 150,
            height: 150,
            child: Container(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/pickUpPoint.png',
                    width: 40,
                    height: 40,
                  ),
                  Container(
                    width: 10,
                    height: 12,
                    decoration: BoxDecoration(
                      color: Colors.amber,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 70),
                ],
              ),
            ),
          ),
        );
      } catch (e) {
        print("Error adding pickup point marker: $e");
      }
    }

    return markers;
  }

  Widget _buildZoomButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          heroTag: 'zoomIn',
          backgroundColor: Colors.black,
          onPressed: () {
            if (myPoint != null) {
              setState(() {
                if (zoomLevel < 30) {
                  zoomLevel++;
                  mapController.move(myPoint!, zoomLevel);
                }
              });
            }
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),
        const SizedBox(height: 10),
        FloatingActionButton(
          heroTag: 'zoomOut',
          backgroundColor: Colors.black,
          onPressed: () {
            if (myPoint != null) {
              setState(() {
                if (zoomLevel > 1) {
                  zoomLevel--;
                  mapController.move(myPoint!, zoomLevel);
                }
              });
            }
          },
          child: const Icon(Icons.remove, color: Colors.white),
        ),
      ],
    );
  }

  @override
  void dispose() {
    positionStream?.cancel();
    super.dispose();
  }
}
