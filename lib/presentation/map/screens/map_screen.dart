import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late LatLng myPoint;
  final LatLng startLocation = LatLng(-8.172809203095797, 113.70125647739454);
  final LatLng midLocation = LatLng(-7.9989545841730605, 113.24945852877704);
  final LatLng endLocation = LatLng(-7.37374959, 112.78311713);
  List<LatLng> points = [];
  List<Marker> markers = [];
  final MapController mapController = MapController();
  double zoomLevel = 10; // Track zoom level

  @override
  void initState() {
    super.initState();
    myPoint = startLocation; // Set initial point to startLocation
    markers =
        _setMarkers(); // Set markers for the start, mid, and end locations
    _determinePosition(); // Get the current location
    getRoute(); // Get the route from start to mid and then to end
  }

  List<Marker> _setMarkers() {
    return [
      Marker(
        point: startLocation,
        width: 80,
        height: 80,
        child: const Icon(Icons.location_on, color: Colors.red, size: 45),
      ),
      Marker(
        point: midLocation,
        width: 80,
        height: 80,
        child: const Icon(Icons.location_on, color: Colors.yellow, size: 45),
      ),
      Marker(
        point: endLocation,
        width: 80,
        height: 80,
        child: const Icon(Icons.location_on, color: Colors.green, size: 45),
      ),
    ];
  }

  Future<void> getRoute() async {
    // Get route from start to mid
    await _fetchRoute(startLocation, midLocation);

    // Get route from mid to end
    await _fetchRoute(midLocation, endLocation);
  }

  Future<void> _fetchRoute(LatLng start, LatLng end) async {
    final String url =
        'http://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?geometries=geojson';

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

    // Menentukan apakah izin lokasi sudah diberikan
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Jika izin ditolak, minta izin
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        // Jika izin masih ditolak
        return Future.error('Lokasi tidak diizinkan');
      }
    }

    // Mendapatkan posisi saat ini
    Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
    setState(() {
      myPoint = LatLng(position.latitude, position.longitude);
      mapController.move(
          myPoint, zoomLevel); // Pindah kamera ke lokasi saat ini

      // Tambahkan marker untuk lokasi saat ini
      markers.add(
        Marker(
          point: myPoint,
          width: 80,
          height: 80,
          child: const Icon(Icons.location_on, color: Colors.blue, size: 45),
        ),
      );
    });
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
                    color: Colors.black,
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
