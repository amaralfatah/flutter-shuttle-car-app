import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:shuttle_car/data/models/requests/update_vehicles_rider_request_model.dart';
import 'package:shuttle_car/presentation/driver/map/bloc/vehicles/vehicles_rider_bloc.dart';

import '../../../auth/bloc/tripsByUuid/trips_by_uuid_bloc.dart';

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
  late LatLng startLocation;
  late LatLng endLocation;
  List<LatLng> points = [];
  List<Marker> markers = [];
  final MapController mapController = MapController();
  double zoomLevel = 10;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    // Trigger the BLoC to fetch trips by UUID
    context
        .read<TripsByUuidBloc>()
        .add(TripsByUuIdEvent.fetchTripsByUuid(widget.uuidTrips));

    markers = _setMarkers();
    _determinePosition();
    getRoute();
  }

  Future<void> getRoute() async {
    await _fetchRoute(startLocation, endLocation);
  }

  Future<void> _determinePosition() async {
    LocationPermission permission;

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Lokasi not responding');
      }
    }

    // Mulai timer untuk mengupdate lokasi setiap 15 detik
    _timer = Timer.periodic(const Duration(seconds: 15), (Timer timer) async {
      // Mendapatkan posisi saat ini lagi
      Position newPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      setState(() {
        myPoint = LatLng(newPosition.latitude, newPosition.longitude);
        mapController.move(myPoint, zoomLevel); // Pindah kamera ke lokasi baru
      });

      // double latitudeValue = -8.030143507294339;
      // double longitudeValue = 113.77705337631086;
      double latitudeValue = myPoint.latitude;
      double longitudeValue = myPoint.longitude;

      // Format dengan 10 angka desimal
      String formattedLatitude = latitudeValue.toStringAsFixed(10);
      String formattedLongitude = longitudeValue.toStringAsFixed(10);

      // Memeriksa panjang string sebelum memasukkan ke database
      if (formattedLatitude.length <= 50 && formattedLongitude.length <= 50) {
        // Lanjutkan untuk menyimpan ke database
        print("Latitude: $formattedLatitude, Longitude: $formattedLongitude");
      } else {
        print("Error: Nilai melebihi batas panjang kolom di database.");
      }
      // Data update realtime
      final updateData = UpdateVehiclesRiderRequestModel(
        vehicles: Vehicle(
          uuid: 'e0512e77-5ab5-45c5-b7d6-df13b29ec402',
          name: 'hiace bondososo 01',
          type: 'hiace bondowoso 01',
          plate: 'P 3031 AG',
          capacity: 15,
          latitude: formattedLatitude,
          longitude: formattedLongitude,
          lastSeen: DateTime.now(),
          status: 1,
        ),
        users: Users(
          uuid: 'ca2343cc-578c-4feb-9f02-c4b0b9e7c8ea',
          role: 3,
        ),
      );

// Mengirim data ke API
      context.read<VehiclesRiderBloc>().add(
          VehiclesRiderEvent.updateVehiclesRider(
              data: updateData,
              vehicleRiderUuId: "83a48aab-b166-4244-808e-38f553d4ced3"));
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
              // Mengonversi latitude dan longitude dari trips
              myPoint = LatLng(
                double.parse(
                  trips.response[0].destinationRider[0].vehiclesRider.vehicles
                      .longitude,
                ), // Longitude kendaraan
                double.parse(
                  trips.response[0].destinationRider[0].vehiclesRider.vehicles
                      .longitude,
                ), // Longitude kendaraan
              );
              startLocation = LatLng(
                double.parse(
                    trips.response[0].originLat), // Latitude titik awal
                double.parse(
                    trips.response[0].originLong), // Longitude titik awal
              );
              endLocation = LatLng(
                double.parse(trips.response[0].destLat), // Latitude titik akhir
                double.parse(
                    trips.response[0].destLong), // Longitude titik akhir
              );

              // vehicles rider on trips <destination rider>
              for (var vehiclesRiderByTrips
                  in trips.response[0].destinationRider) {
                print(
                    "Adding Vehicle Rider Marker: Latitude: ${vehiclesRiderByTrips.vehiclesRider.vehicles.latitude}, Longitude: ${vehiclesRiderByTrips.vehiclesRider.vehicles.longitude}");
                markers.add(
                  Marker(
                    point: LatLng(
                      double.parse(
                        vehiclesRiderByTrips.vehiclesRider.vehicles.latitude,
                      ),
                      double.parse(
                        vehiclesRiderByTrips.vehiclesRider.vehicles.longitude,
                      ),
                    ),
                    width: 80,
                    height: 80,
                    child: const Icon(Icons.car_rental_outlined,
                        color: Colors.orange, size: 40),
                  ),
                );
              }

              // for pickUp
              for (var point in trips.response[0].pickupPoints) {
                markers.add(
                  Marker(
                    point: LatLng(double.parse(point.latitude),
                        double.parse(point.longitude)),
                    width: 80,
                    height: 80,
                    child: const Icon(Icons.local_parking_sharp,
                        color: Colors.yellowAccent, size: 40),
                  ),
                );
              }

              return Stack(
                children: [
                  FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter: myPoint, // Lokasi kendaraan
                      initialZoom: zoomLevel,
                    ),
                    children: [
                      TileLayer(
                        urlTemplate:
                            "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                        userAgentPackageName:
                            'dev.fleaflet.flutter_map.example',
                      ),
                      MarkerLayer(markers: markers), // Tambahkan markers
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

  Widget _buildZoomButtons() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        const SizedBox(height: 10),
        FloatingActionButton(
          heroTag: 'zoomIn', // Set heroTag yang unik
          backgroundColor: Colors.black,
          onPressed: () {
            setState(() {
              if (zoomLevel < 20) {
                zoomLevel++;
                mapController.move(myPoint, zoomLevel);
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
          heroTag: 'zoomOut', // Set heroTag yang unik
          backgroundColor: Colors.black,
          onPressed: () {
            setState(() {
              if (zoomLevel > 1) {
                zoomLevel--;
                mapController.move(myPoint, zoomLevel);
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

  static const IconData anchor = IconData(0xe084, fontFamily: 'MaterialIcons');

  List<Marker> _setMarkers() {
    // Buat marker untuk origin, kendaraan, dan destination
    List<Marker> markers = [
      Marker(
        point: startLocation,
        width: 80,
        height: 80,
        child: const Icon(
          anchor,
          color: Colors.green,
          size: 45,
        ),
      ),
      Marker(
        point: endLocation,
        width: 80,
        height: 80,
        child: const Icon(
          anchor,
          color: Colors.red,
          size: 45,
        ),
      ),
    ];

    return markers;
  }

  Future<void> _fetchRoute(LatLng start, LatLng end) async {
    final String url =
        'http://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?steps=true&annotations=true&geometries=geojson&overview=full';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List<dynamic> coordinates =
          data['routes'][0]['geometry']['coordinates'];

      setState(() {
        // Add the route points to the existing points
        points.addAll(
            coordinates.map((coord) => LatLng(coord[1], coord[0])).toList());

        // Move the camera to the center of the route
        LatLngBounds bounds = LatLngBounds.fromPoints(points);
        mapController.move(bounds.center, zoomLevel);
      });
    } else {
      throw Exception('Failed to load route');
    }
  }

  @override
  void dispose() {
    _timer?.cancel(); // Hentikan timer saat widget dihapus
    super.dispose();
  }
}
