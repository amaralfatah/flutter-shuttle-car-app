import 'dart:async';
import 'dart:convert';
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

class MapScreenDrivers extends StatefulWidget {
  final String uuidTrips;

  const MapScreenDrivers({super.key, required this.uuidTrips});

  @override
  State<MapScreenDrivers> createState() => _MapScreenDriversState();
}

class _MapScreenDriversState extends State<MapScreenDrivers> {
  LatLng myPoint = LatLng(0, 0);
  LatLng? startLocation;
  LatLng? endLocation;
  List<LatLng> points = [];
  List<Marker> markers = [];
  final MapController mapController = MapController();
  double zoomLevel = 10;
  Timer? _timer;
  double? bearing = 0.0;

  @override
  void initState() {
    super.initState();

    // Mengambil data perjalanan berdasarkan UUID dan memantau data kendaraan driver lain
    context
        .read<TripsByUuidBloc>()
        .add(TripsByUuIdEvent.fetchTripsByUuid(widget.uuidTrips));
    context
        .read<VehicleRiderByUuidBloc>()
        .add(const VehicleRiderByUuidEvent.fetchVehicleRiderByUuid());
  }

  Future<void> _determinePosition(TripsByUuidResponseModel trips) async {
    LocationPermission permission;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Lokasi tidak tersedia');
      }
    }

    _timer = Timer.periodic(const Duration(seconds: 10), (Timer timer) async {
      try {
        Position newPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        );

        double heading = newPosition.heading;

        if (mounted) {
          setState(() {
            myPoint = LatLng(newPosition.latitude, newPosition.longitude);
            bearing = heading;
            markers = _setMarkers(trips);
          });

          // Mengirimkan posisi terbaru ke server
          double latitudeValue = myPoint.latitude;
          double longitudeValue = myPoint.longitude;

          String formattedLatitude = latitudeValue.toStringAsFixed(10);
          String formattedLongitude = longitudeValue.toStringAsFixed(10);

          final vehicleRiderByUuidState =
              context.read<VehicleRiderByUuidBloc>().state;

          vehicleRiderByUuidState.when(
            initial: () {},
            loading: () {},
            success: (response) {
              final updateData = UpdateVehiclesRiderRequestModel(
                vehicles: Vehicle(
                  uuid: response.data.vehicles.uuid,
                  name: response.data.vehicles.name,
                  type: response.data.vehicles.type,
                  plate: response.data.vehicles.plate,
                  capacity: response.data.vehicles.capacity,
                  latitude: formattedLatitude,
                  longitude: formattedLongitude,
                  lastSeen: DateTime.now(),
                  status: 3,
                ),
                users: Users(
                  uuid: response.data.users.uuid,
                  role: 3,
                ),
              );

              context.read<VehiclesRiderBloc>().add(
                    VehiclesRiderEvent.updateVehiclesRider(
                      data: updateData,
                      vehicleRiderUuId: response.data.uuid,
                    ),
                  );
            },
            error: (message) {
              print("Error saat fetch data kendaraan: $message");
            },
          );
        }
      } catch (e) {
        print("Error mendapatkan lokasi: $e");
      }
    });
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
              startLocation = LatLng(
                double.parse(trips.response[0].originLat),
                double.parse(trips.response[0].originLong),
              );
              endLocation = LatLng(
                double.parse(trips.response[0].destLat),
                double.parse(trips.response[0].destLong),
              );

              markers = _setMarkers(
                  trips); // Set marker berdasarkan trips dan lokasi driver lain
              if (startLocation != null &&
                  endLocation != null &&
                  points.isEmpty) {
                _fetchRoute(startLocation!, endLocation!);
              }

              _determinePosition(
                  trips); // Panggil _determinePosition untuk memperbarui posisi secara real-time

              return Stack(
                children: [
                  FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter:
                          myPoint, // Mengubah peta agar mengikuti posisi terkini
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
                ],
              );
            },
            error: (message) => Center(child: Text('Error: $message')),
          );
        },
      ),
      floatingActionButton: _buildZoomButtons(),
    );
  }

  // Menambahkan driver lain di sekitar perjalanan
  List<Marker> _setMarkers(TripsByUuidResponseModel trips) {
    List<Marker> markers = [];

    // Marker lokasi saya
    markers.add(
      Marker(
        point: myPoint,
        width: (20 * zoomLevel).clamp(15, 50),
        height: (20 * zoomLevel).clamp(15, 50),
        child: Transform.rotate(
          angle: (bearing ?? 0) * (3.14159 / 180),
          child: Image.asset(
            'assets/images/bus.png',
            width: (20 * zoomLevel).clamp(15, 50),
            height: (20 * zoomLevel).clamp(15, 50),
          ),
        ),
      ),
    );

    // Marker untuk lokasi awal
    if (startLocation != null) {
      markers.add(
        Marker(
          point: startLocation!,
          width: 80,
          height: 80,
          child: const Icon(Icons.location_on, color: Colors.green, size: 45),
        ),
      );
    }

    // Marker untuk lokasi tujuan
    if (endLocation != null) {
      markers.add(
        Marker(
          point: endLocation!,
          width: 80,
          height: 80,
          child: const Icon(Icons.location_on, color: Colors.red, size: 45),
        ),
      );
    }

    // Menambahkan marker driver lain
    for (var vehicleRiders in trips.response[0].destinationRider) {
      markers.add(
        Marker(
          point: LatLng(
            double.parse(vehicleRiders.vehiclesRider.vehicles.latitude),
            double.parse(vehicleRiders.vehiclesRider.vehicles.longitude),
          ),
          width: (20 * zoomLevel).clamp(15, 50),
          height: (20 * zoomLevel).clamp(15, 50),
          child: Transform.rotate(
            angle: (bearing ?? 0) * (3.14159 / 180),
            child: Image.asset(
              'assets/images/bus.png',
              width: (20 * zoomLevel).clamp(15, 50),
              height: (20 * zoomLevel).clamp(15, 50),
            ),
          ),
        ),
      );
    }

    return markers;
  }

  Future<void> _fetchRoute(LatLng start, LatLng end) async {
    final String url =
        'http://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?steps=true&annotations=true&geometries=geojson&overview=full';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data is Map<String, dynamic> && data['routes'] is List) {
        final List<dynamic> coordinates =
            data['routes'][0]['geometry']['coordinates'];

        setState(() {
          points =
              coordinates.map((coord) => LatLng(coord[1], coord[0])).toList();
        });
      }
    } else {
      throw Exception('Failed to load route');
    }
  }

  Widget _buildZoomButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          heroTag: 'zoomIn',
          backgroundColor: Colors.black,
          onPressed: () {
            setState(() {
              if (zoomLevel < 20) {
                zoomLevel++;
                mapController.move(myPoint,
                    zoomLevel); // Memperbesar dan mengikuti posisi saya
              }
            });
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),
        const SizedBox(height: 10),
        FloatingActionButton(
          heroTag: 'zoomOut',
          backgroundColor: Colors.black,
          onPressed: () {
            setState(() {
              if (zoomLevel > 1) {
                zoomLevel--;
                mapController.move(myPoint,
                    zoomLevel); // Memperkecil dan mengikuti posisi saya
              }
            });
          },
          child: const Icon(Icons.remove, color: Colors.white),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
