import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:http/http.dart' as http;

import '../../../../data/models/responses/trips_response_by_uuid.dart';
import '../../../auth/bloc/tripsByUuid/trips_by_uuid_bloc.dart';

class MapScreenUser extends StatefulWidget {
  final String uuidTrips;

  const MapScreenUser({
    Key? key,
    required this.uuidTrips,
  }) : super(key: key);

  @override
  State<MapScreenUser> createState() => _MapScreenUserState();
}

class _MapScreenUserState extends State<MapScreenUser> {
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
    context
        .read<TripsByUuidBloc>()
        .add(TripsByUuIdEvent.fetchTripsByUuid(widget.uuidTrips));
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

              markers = _setMarkers(trips); // Set marker berdasarkan trips
              if (startLocation != null &&
                  endLocation != null &&
                  points.isEmpty) {
                _fetchRoute(startLocation!, endLocation!);
              }

              return Stack(
                children: [
                  RepaintBoundary(
                    // Mencegah render ulang yang tidak perlu
                    child: FlutterMap(
                      mapController: mapController,
                      options: MapOptions(
                        initialCenter: startLocation ?? LatLng(0, 0),
                        minZoom: zoomLevel,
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
    List<Marker> markers = [];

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

    // Marker untuk kendaraan yang sesuai di rute tertentu
    for (var vehicleRiders in trips.response[0].destinationRider) {
      markers.add(
        Marker(
          point: LatLng(
            double.parse(vehicleRiders.vehiclesRider.vehicles.latitude),
            double.parse(vehicleRiders.vehiclesRider.vehicles.longitude),
          ),
          width:
              (20 * zoomLevel).clamp(15, 50), // Ukuran berdasarkan zoom level
          height: (20 * zoomLevel).clamp(15, 50),
          child: Transform.rotate(
            angle: (0) * (3.14159 / 180), // Tidak ada rotasi di sini
            child: Image.asset(
              'assets/images/bus.png',
              width: (20 * zoomLevel).clamp(15, 50),
              height: (20 * zoomLevel).clamp(15, 50),
            ),
          ),
        ),
      );
    }

    // Marker untuk pickup points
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

  Future<void> _fetchRoute(LatLng start, LatLng end) async {
    final String url =
        'http://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${end.longitude},${end.latitude}?steps=true&annotations=true&geometries=geojson&overview=full';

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
                mapController.move(endLocation!, zoomLevel);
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
