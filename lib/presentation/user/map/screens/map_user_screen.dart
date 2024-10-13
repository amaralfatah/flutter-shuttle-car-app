import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import '../../../../data/models/responses/trips_response.model.dart';

class MapScreenUser extends StatefulWidget {
  final String originLat;
  final String originLong;
  final String destLat;
  final String destLong;
  final String vehiclesLat;
  final String vehiclesLong;
  final String uuidVehicle;
  final List<PickupPoint> pickupPoints;
  final List<VehiclesRider> vehicleRider;

  const MapScreenUser({
    Key? key,
    required this.originLat,
    required this.originLong,
    required this.destLat,
    required this.destLong,
    required this.vehiclesLat,
    required this.vehiclesLong,
    required this.uuidVehicle,
    required this.pickupPoints,
    required this.vehicleRider,
  }) : super(key: key);

  @override
  State<MapScreenUser> createState() => _MapScreenUserState();
}

class _MapScreenUserState extends State<MapScreenUser> {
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
    // // Konversi String ke double
    // myPoint = LatLng(
    //   double.parse(widget.vehiclesLat),
    //   double.parse(widget.vehiclesLong),
    // ); // Set initial point to vehicles location
    startLocation = LatLng(
      double.parse(widget.originLat),
      double.parse(widget.originLong),
    );
    endLocation = LatLng(
      double.parse(widget.destLat),
      double.parse(widget.destLong),
    );

    markers = _setMarkers();
    _determinePosition();
    getRoute();
  }

  List<Marker> _setMarkers() {
    // Buat marker untuk origin, kendaraan, dan destination
    List<Marker> markers = [
      Marker(
        point: startLocation,
        width: 80,
        height: 80,
        child: const Icon(Icons.location_on, color: Colors.green, size: 45),
      ),
      // Marker(
      //   point: myPoint,
      //   width: 80,
      //   height: 80,
      //   child: const Icon(Icons.car_rental,
      //       color: Colors.deepPurpleAccent, size: 45),
      // ),
      Marker(
        point: endLocation,
        width: 80,
        height: 80,
        child: const Icon(Icons.location_on, color: Colors.red, size: 45),
      ),
    ];

    // vehicles rider on trips <destination rider>
    for (var vehiclesRiderByTrips in widget.vehicleRider) {
      markers.add(
        Marker(
          point: LatLng(double.parse(vehiclesRiderByTrips.vehicles.latitude),
              double.parse(vehiclesRiderByTrips.vehicles.longitude)),
          width: 80,
          height: 80,
          child: const Icon(Icons.car_rental_outlined,
              color: Colors.orange, size: 40),
        ),
      );
    }

    // for pickUp
    for (var point in widget.pickupPoints) {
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

  Future<void> getRoute() async {
    // Get route from origin to destination
    await _fetchRoute(startLocation, endLocation);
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

    // Mulai timer untuk mengupdate lokasi setiap 15 detik
    _timer = Timer.periodic(const Duration(seconds: 15), (Timer timer) async {
      // Mendapatkan posisi saat ini lagi
      Position newPosition = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      setState(() {
        myPoint = LatLng(newPosition.latitude, newPosition.longitude);
        mapController.move(myPoint, zoomLevel); // Pindah kamera ke lokasi baru
      });

      //   // Kirim update ke API
      //   final updateData = UpdateVehiclesRequestModel.create(
      //     name: 'hiace bondososo 01',
      //     type: 'hiace bondowoso 01',
      //     plate: 'P 3031 AG',
      //     capacity: 15,
      //     latitude: myPoint.latitude.toString(),
      //     longitude: myPoint.longitude.toString(),
      //     status: 1,
      //   );

      //   // update api
      //   // ignore: use_build_context_synchronously
      //   context.read<VehiclesBloc>().add(VehiclesEvent.updateVehicles(
      //       data: updateData, vehicleUuId: widget.UuidVehicle));
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Hentikan timer saat widget dihapus
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialCenter: myPoint,
              initialZoom: zoomLevel,
              onTap: (tapPosition, latLng) {
                // Optional: handle map tap
              },
            ),
            children: [
              TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                userAgentPackageName: 'dev.fleaflet.flutter_map.example',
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
}
