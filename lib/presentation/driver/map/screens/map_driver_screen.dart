// map_driver_screen.dart
import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:shuttle_car/data/models/requests/update_vehicles_rider_request_model.dart';
import 'package:shuttle_car/data/models/responses/trips_response_by_uuid.dart';
import 'package:shuttle_car/presentation/driver/map/bloc/vehicles/vehicles_rider_bloc.dart';
import 'package:shuttle_car/presentation/driver/map/widgets/error_overlay.dart';
import 'package:shuttle_car/presentation/driver/map/widgets/loading_overlay.dart';
import 'package:shuttle_car/presentation/driver/map/widgets/map_controls.dart';
import 'package:shuttle_car/presentation/driver/map/widgets/map_layer.dart';
import 'package:shuttle_car/presentation/driver/map/widgets/route_info_panel.dart';

import '../../../auth/bloc/tripsByUuid/trips_by_uuid_bloc.dart';
import '../bloc/vehicleRiderByUuId/vehicle_rider_by_uuid_bloc.dart';

class MapDriverScreen extends StatefulWidget {
  final String uuidTrips;

  const MapDriverScreen({super.key, required this.uuidTrips});

  @override
  State<MapDriverScreen> createState() => _MapDriverScreenState();
}

class _MapDriverScreenState extends State<MapDriverScreen> {
  final MapController mapController = MapController();
  Timer? locationTimer;
  StreamSubscription<Position>? positionStream;

  // State variables
  LatLng? myPoint;
  LatLng? startLocation;
  LatLng? endLocation;
  List<LatLng> routePoints = [];
  double zoomLevel = 15;
  double? bearing = 0.0;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    _initializeMap();
  }

  Future<void> _initializeMap() async {
    try {
      await _setupLocationTracking();
      await _fetchInitialData();
    } catch (e) {
      setState(() {
        errorMessage = 'Failed to initialize map: $e';
        isLoading = false;
      });
    }
  }

  Future<void> _fetchInitialData() async {
    context
        .read<TripsByUuidBloc>()
        .add(TripsByUuIdEvent.fetchTripsByUuid(widget.uuidTrips));

    context
        .read<VehicleRiderByUuidBloc>()
        .add(const VehicleRiderByUuidEvent.fetchVehicleRiderByUuid());

    setState(() {
      isLoading = false;
    });
  }

  void _onPositionUpdate(Position position) {
    setState(() {
      myPoint = LatLng(position.latitude, position.longitude);
      bearing = position.heading;
    });
    _sendLocationUpdate();
  }

  Future<void> _sendLocationUpdate() async {
    if (myPoint == null) return;

    final latitudeValue = myPoint!.latitude;
    final longitudeValue = myPoint!.longitude;

    String formattedLatitude = latitudeValue.toStringAsFixed(10);
    String formattedLongitude = longitudeValue.toStringAsFixed(10);

    final vehicleRiderByUuidState =
        context.read<VehicleRiderByUuidBloc>().state;

    vehicleRiderByUuidState.when(
      initial: () {},
      loading: () {},
      success: (response) {
        if (response.data.isNotEmpty) {
          final vehicleData = response.data[0];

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
        debugPrint('Error fetching vehicle data: $message');
      },
    );
  }

  Future<void> _fetchRoute(LatLng start, LatLng end) async {
    final url = 'http://router.project-osrm.org/route/v1/driving/'
        '${start.longitude},${start.latitude};'
        '${end.longitude},${end.latitude}'
        '?steps=true&annotations=true&geometries=geojson&overview=full';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          routePoints = _parseRoutePoints(data);
        });
      }
    } catch (e) {
      debugPrint('Error fetching route: $e');
    }
  }

  List<LatLng> _parseRoutePoints(Map<String, dynamic> data) {
    final coordinates = data['routes'][0]['geometry']['coordinates'] as List;
    return coordinates
        .map((coord) => LatLng(coord[1] as double, coord[0] as double))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<TripsByUuidBloc, TripsByUuIdState>(
        listener: (context, state) {
          state.maybeWhen(
            success: (trips) {
              if (trips.response.isNotEmpty) {
                _processTripsData(trips.response[0]);
              }
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return Stack(
            children: [
              MapLayer(
                mapController: mapController,
                myPoint: myPoint,
                startLocation: startLocation,
                endLocation: endLocation,
                routePoints: routePoints,
                pickupPoints: state.maybeWhen(
                  success: (trips) => trips.response[0].pickupPoints,
                  orElse: () => [],
                ),
                otherDrivers: state.maybeWhen(
                  success: (trips) => trips.response[0].destinationRider,
                  orElse: () => [],
                ),
                zoomLevel: zoomLevel,
                bearing: bearing,
              ),
              if (state.maybeWhen(
                success: (_) => true,
                orElse: () => false,
              ))
                RouteInfoPanel(
                  tripData: state.maybeWhen(
                    success: (trips) => trips.response[0],
                    orElse: () => null,
                  ),
                  routePoints: routePoints,
                ),
              Positioned(
                right: 16,
                bottom: MediaQuery.of(context).size.height * 0.05,
                child: MapControls(
                  mapController: mapController,
                  myPoint: myPoint,
                  onZoomIn: () => _updateZoom(1),
                  onZoomOut: () => _updateZoom(-1),
                  onCenterPosition: _centerOnCurrentPosition,
                ),
              ),
              if (isLoading) const LoadingOverlay(),
              if (errorMessage != null)
                ErrorOverlay(
                  message: errorMessage!,
                  onRetry: _initializeMap,
                ),
            ],
          );
        },
      ),
    );
  }

  void _processTripsData(Response tripData) {
    try {
      // Parse koordinat start dan end
      final startLat = double.parse(tripData.originLat);
      final startLng = double.parse(tripData.originLong);
      final endLat = double.parse(tripData.destLat);
      final endLng = double.parse(tripData.destLong);

      setState(() {
        startLocation = LatLng(startLat, startLng);
        endLocation = LatLng(endLat, endLng);
      });

      // Fetch route
      _fetchRouteAndCreatePolyline(
        LatLng(startLat, startLng),
        LatLng(endLat, endLng),
      );
    } catch (e) {
      debugPrint('Error processing trip data: $e');
    }
  }

  Future<void> _fetchRouteAndCreatePolyline(LatLng start, LatLng end) async {
    try {
      final url = Uri.parse('http://router.project-osrm.org/route/v1/driving/'
          '${start.longitude},${start.latitude};'
          '${end.longitude},${end.latitude}'
          '?steps=true&geometries=polyline&overview=full');

      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['routes'] != null && (data['routes'] as List).isNotEmpty) {
          final route = data['routes'][0];
          final geometry = route['geometry'] as String;

          setState(() {
            routePoints = _decodePolyline(geometry);
          });
        }
      }
    } catch (e) {
      debugPrint('Error fetching route: $e');
    }
  }

  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;
      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);
      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng(lat / 1e5, lng / 1e5));
    }

    return points;
  }

// Update Geolocator deprecated method
  Future<void> _setupLocationTracking() async {
  final permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    final newPermission = await Geolocator.requestPermission();
    if (newPermission == LocationPermission.denied) {
      throw Exception('Location permission denied');
    }
  }

  // Get initial position
  final position = await Geolocator.getCurrentPosition(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
    ),
  );

  setState(() {
    myPoint = LatLng(position.latitude, position.longitude);
    bearing = position.heading;
  });

  // Buat timer untuk update setiap 15 detik
  Timer.periodic(const Duration(seconds: 5), (_) async {
    try {
      final newPosition = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      _onPositionUpdate(newPosition);
    } catch (e) {
      debugPrint('Error getting position: $e');
    }
  });
}

  void _updateZoom(int direction) {
    if (myPoint == null) return;

    setState(() {
      zoomLevel = (zoomLevel + direction).clamp(5.0, 18.0);
      mapController.move(myPoint!, zoomLevel);
    });
  }

  void _centerOnCurrentPosition() {
    if (myPoint == null) return;
    mapController.move(myPoint!, zoomLevel);
  }

  @override
  void dispose() {
    locationTimer?.cancel();
    super.dispose();
  }
}
