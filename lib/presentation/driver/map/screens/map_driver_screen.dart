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

  const MapScreenDrivers({
    Key? key,
    required this.uuidTrips,
  }) : super(key: key);

  @override
  State<MapScreenDrivers> createState() => _MapScreenDriversState();
}

class _MapScreenDriversState extends State<MapScreenDrivers> {
  late LatLng myPoint;
  LatLng? startLocation;
  LatLng? endLocation;
  List<LatLng> points = [];
  List<Marker> markers = [];
  final MapController mapController = MapController();
  double zoomLevel = 10;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    // Mengirimkan event ke BLoC untuk mengambil data trips berdasarkan UUID
    context
        .read<TripsByUuidBloc>()
        .add(TripsByUuIdEvent.fetchTripsByUuid(widget.uuidTrips));

    context
        .read<VehicleRiderByUuidBloc>()
        .add(const VehicleRiderByUuidEvent.fetchVehicleRiderByUuid());

    _determinePosition();
  }

  Future<void> _determinePosition() async {
    LocationPermission permission;

    // check permission geolocator
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // access geo locator
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Lokasi not responding');
      }
    }

    // Mulai timer untuk memperbarui lokasi setiap 15 detik
    _timer = Timer.periodic(const Duration(seconds: 5), (Timer timer) async {
      Position newPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      setState(() {
        myPoint = LatLng(newPosition.latitude, newPosition.longitude);
        // mapController.move(myPoint, zoomLevel); // Pindah kamera ke lokasi baru
      });

      double latitudeValue = myPoint.latitude;
      double longitudeValue = myPoint.longitude;

      // Format dengan 10 angka desimal
      String formattedLatitude = latitudeValue.toStringAsFixed(10);
      String formattedLongitude = longitudeValue.toStringAsFixed(10);
      // Mendengarkan status dari BLoC untuk mendapatkan data kendaraan
      final vehicleRiderByUuidState =
          context.read<VehicleRiderByUuidBloc>().state;

      vehicleRiderByUuidState.when(
          initial: () {},
          loading: () {},
          success: (response) {
            // Cetak data kendaraan hanya jika data berhasil diambil
            print("Data vehicles Rider: $response");

            // Perbarui data kendaraan secara real-time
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

            print("update data behicles tider timer 15 second");
            context.read<VehiclesRiderBloc>().add(
                  VehiclesRiderEvent.updateVehiclesRider(
                    data: updateData,
                    vehicleRiderUuId: response.data.uuid,
                  ),
                );
          },
          error: (message) {
            // Tangani kesalahan saat mengambil data kendaraan
            print("Error saat fetch data kendaraan: $message");
          });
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
              // Mengambil data trips yang berhasil dan mengonversi ke koordinat
              myPoint = LatLng(
                double.parse(trips.response[0].destinationRider[0].vehiclesRider
                    .vehicles.latitude),
                double.parse(trips.response[0].destinationRider[0].vehiclesRider
                    .vehicles.longitude),
              );
              startLocation = LatLng(
                double.parse(trips.response[0].originLat),
                double.parse(trips.response[0].originLong),
              );
              endLocation = LatLng(
                double.parse(trips.response[0].destLat),
                double.parse(trips.response[0].destLong),
              );

              markers = _setMarkers(trips); // Set marker berdasarkan trips
              if (startLocation != null &&
                  endLocation != null &&
                  points.isEmpty) {
                _fetchRoute(startLocation!, endLocation!);
              }

              return Stack(
                children: [
                  FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter: startLocation!,
                      initialZoom: zoomLevel,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                        userAgentPackageName:
                            'dev.fleaflet.flutter_map.example',
                      ),
                      MarkerLayer(markers: markers),
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: points,
                            color: Colors.blue,
                            strokeWidth: 5,
                          ),
                        ],
                      ),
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

  List<Marker> _setMarkers(TripsByUuidResponseModel trips) {
    List<Marker> markers = [
      Marker(
        point: startLocation!,
        width: 80,
        height: 80,
        child: Container(
          alignment: Alignment.bottomCenter, // Mengatur posisi di bawah
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on, color: Colors.green, size: 45),
              const SizedBox(height: 0),
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
      Marker(
        point: endLocation!,
        width: 80,
        height: 80,
        child: Container(
          alignment: Alignment.bottomCenter, // Mengatur posisi di bawah
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on, color: Colors.red, size: 43),
              const SizedBox(height: 0),
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ),
      ),
    ];

    for (var vehicleRider in trips.response[0].destinationRider) {
      markers.add(
        Marker(
          point: LatLng(
              double.parse(vehicleRider.vehiclesRider.vehicles.latitude),
              double.parse(vehicleRider.vehiclesRider.vehicles.longitude)),
          width: 80,
          height: 80,
          child: Container(
            alignment: Alignment.bottomCenter,
            child: Container(
              alignment: Alignment.bottomCenter,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/bus.png',
                    width: 40,
                    height: 40,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    for (var point in trips.response[0].pickupPoints) {
      markers.add(
        Marker(
          point: LatLng(
              double.parse(point.latitude), double.parse(point.longitude)),
          width: 80,
          height: 80,
          child: Container(
            alignment: Alignment.bottomCenter, // Mengatur posisi di bawah
            child: Container(
              alignment: Alignment.bottomCenter, // Mengatur posisi di bawah
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    'assets/images/pickUpPoint.png',
                    width: 40,
                    height: 40,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return markers;
  }

  Future<void> _fetchRoute(LatLng? start, LatLng? end) async {
    final String url =
        'http://router.project-osrm.org/route/v1/driving/${start?.longitude},${start?.latitude};${end?.longitude},${end?.latitude}?steps=true&annotations=true&geometries=geojson&overview=full';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      final List<dynamic> coordinates = data['routes'].isNotEmpty
          ? data['routes'][0]['geometry']['coordinates']
          : [];

      setState(() {
        points.clear();
        points.addAll(
            coordinates.map((coord) => LatLng(coord[1], coord[0])).toList());

        // if (points.isNotEmpty) {
        //   LatLngBounds bounds = LatLngBounds.fromPoints(points);
        //   mapController.move(bounds.center, zoomLevel);
        // }
      });
    } else {
      throw Exception('Failed to load route');
    }
  }

  Widget _buildZoomButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const SizedBox(height: 10),
        FloatingActionButton(
          heroTag: 'zoomIn',
          backgroundColor: Colors.black,
          onPressed: () {
            setState(() {
              if (zoomLevel < 20) {
                zoomLevel++;
                mapController.move(startLocation!, zoomLevel);
              }
            });
          },
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 10),
        FloatingActionButton(
          heroTag: 'zoomOut',
          backgroundColor: Colors.black,
          onPressed: () {
            setState(() {
              if (zoomLevel > 1) {
                zoomLevel--;
                mapController.move(startLocation!, zoomLevel);
              }
            });
          },
          child: const Icon(
            Icons.remove,
            color: Colors.white,
          ),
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
