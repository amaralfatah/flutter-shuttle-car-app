import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:open_route_service/open_route_service.dart';
import 'package:shuttle_car/core/constants/variables.dart';
import 'package:geolocator/geolocator.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  late LatLng myPoint;
  bool isLoading = false;
  final LatLng startLocation = LatLng(-7.915336282395875, 113.82258263510542);
  final LatLng endLocation = LatLng(-8.172809203095797, 113.70125647739454);
  List<LatLng> points = [];
  List<Marker> markers = [];
  final MapController mapController = MapController();
  double zoomLevel = 10; // Track zoom level

  @override
  void initState() {
    super.initState();
    myPoint = startLocation; // Set initial point to startLocation
    getCoordinates(startLocation,
        endLocation); // Fetch route coordinates on initialization
    _determinePosition(); // Get the current location
  }

  Future<void> getCoordinates(LatLng lat1, LatLng lat2) async {
    setState(() {
      isLoading = true;
    });

    final OpenRouteService client = OpenRouteService(
      apiKey: Variables.openRouteServiceApiKey,
    );

    try {
      final List<ORSCoordinate> routeCoordinates =
          await client.directionsRouteCoordsGet(
        startCoordinate:
            ORSCoordinate(latitude: lat1.latitude, longitude: lat1.longitude),
        endCoordinate:
            ORSCoordinate(latitude: lat2.latitude, longitude: lat2.longitude),
      );

      final List<LatLng> routePoints = routeCoordinates
          .map(
              (coordinate) => LatLng(coordinate.latitude, coordinate.longitude))
          .toList();

      setState(() {
        points = routePoints;

        // Set markers for start and end locations
        markers = [
          Marker(
            point: startLocation,
            width: 80,
            height: 80,
            child: const Icon(Icons.location_on, color: Colors.red, size: 45),
          ),
          Marker(
            point: endLocation,
            width: 80,
            height: 80,
            child: const Icon(Icons.location_on, color: Colors.green, size: 45),
          ),
        ];

        // Move the camera to the center of the route
        LatLngBounds bounds = LatLngBounds.fromPoints(routePoints);
        mapController.move(bounds.center, zoomLevel);
      });
    } catch (e) {
      print('Error fetching route: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengambil rute. Silakan coba lagi.'),
          action: SnackBarAction(
            label: 'Coba Lagi',
            onPressed: () {
              // getCoordinates(
              //     startLocation, endLocation); // Mengulang permintaan
            },
          ),
        ),
      );
    } finally {
      setState(() {
        isLoading = false;
      });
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

  void _handleTap(LatLng latLng) {
    setState(() {
      if (markers.length < 2) {
        markers.add(
          Marker(
            point: latLng,
            width: 80,
            height: 80,
            child: Draggable(
              feedback: const Icon(
                Icons.location_on,
                color: Colors.black,
                size: 45,
              ),
              child: const Icon(
                Icons.location_on,
                color: Colors.black,
                size: 45,
              ),
              childWhenDragging: Container(), // Optional
            ),
          ),
        );
      }

      if (markers.length == 1) {
        mapController.move(latLng, zoomLevel);
      }

      if (markers.length == 2) {
        LatLngBounds bounds = LatLngBounds.fromPoints(
            markers.map((marker) => marker.point).toList());

        // Calculate the center and move the map
        final center = bounds.center;
        mapController.move(center, zoomLevel); // Use the tracked zoom level

        getCoordinates(markers[0].point, markers[1].point);
      }
    });
  }

  void _clearMarkers() {
    setState(() {
      markers.clear();
      points.clear();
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
              initialZoom: zoomLevel,
              initialCenter: myPoint, // Use 'center' to set initial view
              onTap: (tapPosition, latLng) => _handleTap(latLng),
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
          // if (isLoading) _buildLoadingIndicator(),
          // _buildTopButton(),
        ],
      ),
      floatingActionButton: _buildZoomButtons(),
    );
  }

  // Widget _buildLoadingIndicator() {
  //   return Container(
  //     color: Colors.black.withOpacity(0.5),
  //     child: BackdropFilter(
  //       filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
  //       child: const Center(
  //         child: CircularProgressIndicator(
  //           color: Colors.white,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildTopButton() {
  //   final width = MediaQuery.of(context).size.width;
  //   final height = MediaQuery.of(context).size.height;

  //   return Positioned(
  //     top: MediaQuery.of(context).padding.top + 20.0,
  //     left: width / 2 -
  //         (width * 0.25), // Setengah dari lebar untuk penentuan posisi
  //     child: Align(
  //       child: TextButton(
  //         onPressed: () {
  //           if (markers.isEmpty) {
  //             print('Marcar pontos no mapa');
  //           } else {
  //             _clearMarkers();
  //           }
  //         },
  //         child: Container(
  //           width: width * 0.5, // 50% dari lebar layar
  //           height: height * 0.07, // 7% dari tinggi layar
  //           decoration: BoxDecoration(
  //             color: Colors.black,
  //             borderRadius: BorderRadius.circular(10),
  //           ),
  //           child: Center(
  //             child: Text(
  //               markers.isEmpty ? "Tandai rute di peta" : "Bersihkan rute",
  //               style: const TextStyle(color: Colors.white, fontSize: 18),
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }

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
                // Update the map position after changing zoom level
                mapController.move(mapController.camera.center, zoomLevel);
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
                // Update the map position after changing zoom level
                mapController.move(mapController.camera.center, zoomLevel);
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
