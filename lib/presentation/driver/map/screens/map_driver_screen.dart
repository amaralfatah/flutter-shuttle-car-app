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

    _determinePosition();
  }

  Future<void> _determinePosition() async {
    LocationPermission permission;

    // Cek izin lokasi
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Lokasi tidak merespon');
      }
    }

    // Dapatkan posisi saat ini
    Position newPosition = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);

    // Update posisi di UI
    setState(() {
      myPoint = LatLng(newPosition.latitude, newPosition.longitude);
      mapController.move(
          myPoint, zoomLevel); // Memindahkan kamera ke lokasi baru
    });

    String formattedLatitude = newPosition.latitude.toStringAsFixed(10);
    String formattedLongitude = newPosition.longitude.toStringAsFixed(10);

    // Ambil data kendaraan berdasarkan UUID
    context
        .read<VehicleRiderByUuidBloc>()
        .add(VehicleRiderByUuidEvent.fetchVehicleRiderByUuid());

    // Tunggu sampai state BLoC di-update
    // ignore: use_build_context_synchronously
    final state = context.read<VehicleRiderByUuidBloc>().state;

    // Periksa status dari BLoC
    if (state is _Success) {
      // Ambil data kendaraan
      final vehicleData =
          state.data; // Pastikan 'data' sesuai dengan respons BLoC Anda

      // Update data kendaraan secara real-time
      final updateData = UpdateVehiclesRiderRequestModel(
        vehicles: Vehicle(
          uuid: vehicleData.data.vehicles.uuid, // Ambil UUID dari data
          name: vehicleData.data.vehicles.name, // Ambil nama dari data
          type: vehicleData.data.vehicles.type, // Ambil tipe dari data
          plate: vehicleData.data.vehicles.plate, // Ambil plat dari data
          capacity:
              vehicleData.data.vehicles.capacity, // Ambil kapasitas dari data
          latitude: formattedLatitude,
          longitude: formattedLongitude,
          lastSeen: DateTime.now(),
          status: 1,
        ),
        users: Users(
          uuid: vehicleData.data.users.uuid, // Ambil UUID user dari data
          role: vehicleData.data.users.role, // Ambil role user dari data
        ),
      );

      // Kirim event ke BLoC untuk memperbarui data kendaraan
      context.read<VehiclesRiderBloc>().add(
          VehiclesRiderEvent.updateVe hiclesRider(
              data: updateData, vehicleRiderUuId: vehicleData.data.));
    } else if (state is _Error) {
      // Tangani kesalahan saat pengambilan data kendaraan
      print("Error saat fetch data kendaraan: ${state.error}");
    }
  }

  // Future<void> _determinePosition() async {
  //   LocationPermission permission;

  //   permission = await Geolocator.checkPermission();
  //   if (permission == LocationPermission.denied) {
  //     permission = await Geolocator.requestPermission();
  //     if (permission == LocationPermission.denied) {
  //       return Future.error('Lokasi not responding');
  //     }
  //   }

  //   // Mulai timer untuk mengupdate lokasi setiap 15 detik
  //   _timer = Timer.periodic(const Duration(seconds: 15), (Timer timer) async {
  //   Position newPosition = await Geolocator.getCurrentPosition(
  //       desiredAccuracy: LocationAccuracy.high);

  //   setState(() {
  //     myPoint = LatLng(newPosition.latitude, newPosition.longitude);
  //     mapController.move(
  //         myPoint, zoomLevel); // Memindahkan kamera ke lokasi baru
  //   });

  //   String formattedLatitude = newPosition.latitude.toStringAsFixed(10);
  //   String formattedLongitude = newPosition.longitude.toStringAsFixed(10);

  //   // Update data kendaraan secara real-time
  //   final updateData = UpdateVehiclesRiderRequestModel(
  //     vehicles: Vehicle(
  //       uuid: 'e0512e77-5ab5-45c5-b7d6-df13b29ec402',
  //       name: 'hiace bondososo 01',
  //       type: 'hiace bondowoso 01',
  //       plate: 'P 3031 AG',
  //       capacity: 15,
  //       latitude: formattedLatitude,
  //       longitude: formattedLongitude,
  //       lastSeen: DateTime.now(),
  //       status: 1,
  //     ),
  //     users: Users(
  //       uuid: 'ca2343cc-578c-4feb-9f02-c4b0b9e7c8ea',
  //       role: 3,
  //     ),
  //   );

  //   // Mengirim event ke BLoC untuk memperbarui data kendaraan
  //   context.read<VehiclesRiderBloc>().add(
  //       VehiclesRiderEvent.updateVehiclesRider(
  //           data: updateData,
  //           vehicleRiderUuId: "83a48aab-b166-4244-808e-38f553d4ced3"));
  //   });
  // }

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
                      initialCenter: myPoint,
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
        child: const Icon(Icons.location_on, color: Colors.green, size: 45),
      ),
      Marker(
        point: endLocation!,
        width: 80,
        height: 80,
        child: const Icon(Icons.location_on, color: Colors.red, size: 45),
      ),
    ];

    // Marker untuk kendaraan lain dan pickup point
    for (var vehicleRider in trips.response[0].destinationRider) {
      markers.add(
        Marker(
          point: LatLng(
              double.parse(vehicleRider.vehiclesRider.vehicles.latitude),
              double.parse(vehicleRider.vehiclesRider.vehicles.longitude)),
          width: 80,
          height: 80,
          child: const Icon(Icons.car_rental_outlined,
              color: Colors.orange, size: 40),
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
          child: const Icon(Icons.local_parking_sharp,
              color: Colors.yellowAccent, size: 40),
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

        if (points.isNotEmpty) {
          LatLngBounds bounds = LatLngBounds.fromPoints(points);
          mapController.move(bounds.center, zoomLevel);
        }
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
          heroTag: 'zoomOut',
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

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
