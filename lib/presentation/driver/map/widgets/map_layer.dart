// map_layer.dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:shuttle_car/data/models/responses/trips_response_by_uuid.dart';

// widgets/map_layer.dart
class MapLayer extends StatelessWidget {
  final MapController mapController;
  final String? emailDriver;
  final LatLng? myPoint;
  final LatLng? startLocation;
  final LatLng? endLocation;
  final List<LatLng> routePoints;
  final List<PickupPoint> pickupPoints;
  final List<DestinationRider> otherDrivers;
  final double zoomLevel;
  final double? bearing;

  const MapLayer({
    super.key,
    required this.mapController,
    required this.emailDriver,
    required this.myPoint,
    required this.startLocation,
    required this.endLocation,
    required this.routePoints,
    required this.pickupPoints,
    required this.otherDrivers,
    required this.zoomLevel,
    required this.bearing,
  });

  @override
  Widget build(BuildContext context) {
    if (myPoint == null) return const SizedBox.shrink();

    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: myPoint!,
        initialZoom: zoomLevel,
        minZoom: 4,
        maxZoom: 18,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.app',
        ),
        if (routePoints.isNotEmpty)
          PolylineLayer(
            polylines: [
              Polyline(
                points: routePoints,
                color: Colors.blue,
                strokeWidth: 4,
              ),
            ],
          ),
        // Pickup point connections
        // if (pickupPoints.isNotEmpty)
        //   PolylineLayer(
        //     polylines: _buildPickupConnections(),
        //   ),

        //new

        //   old
        MarkerLayer(
          markers: [
            // Main driver marker
            if (myPoint != null)
              // _buildDriverMarker(
              //   myPoint!,
              //   bearing ?? 0,
              //   isMainDriver: true,
              // ),
              // Other drivers markers
              ...otherDrivers.map((driver) {
                try {
                  final lat =
                      double.parse(driver.vehiclesRider.vehicles.latitude);
                  final long =
                      double.parse(driver.vehiclesRider.vehicles.longitude);

                  // Logic for setting the marker color based on the logged-in driver
                  Color markerColor =
                      (driver.vehiclesRider.vehicles.driver.email ==
                              emailDriver)
                          ? Colors.blue
                          : Colors.grey;

                  return _buildDriverMarker(
                    LatLng(lat, long),
                    0,
                    isMainDriver: false,
                    markerColor:
                        markerColor, // Pass the color to your marker builder
                  );
                } catch (e) {
                  debugPrint('Error creating driver marker: $e');
                  return null;
                }
              }).whereType<Marker>(),
            // Start location
            if (startLocation != null)
              _buildLocationMarker(startLocation!, Colors.green, 'Start'),
            // End location
            if (endLocation != null)
              _buildLocationMarker(endLocation!, Colors.red, 'Destination'),
            // Pickup points
            ...pickupPoints.map((point) {
              try {
                final lat = double.parse(point.latitude);
                final lng = double.parse(point.longitude);
                return _buildPickupMarker(
                  LatLng(lat, lng),
                  point.nameLocation,
                );
              } catch (e) {
                debugPrint('Error creating pickup marker: $e');
                return null;
              }
            }).whereType<Marker>(),
          ],
        ),
      ],
    );
  }

  Marker _buildDriverMarker(LatLng position, double rotation,
      {required bool isMainDriver, Color? markerColor}) {
    return Marker(
      point: position,
      width: 40,
      height: 40,
      child: Transform.rotate(
        angle: rotation * (pi / 180),
        child: Container(
          decoration: BoxDecoration(
            color: isMainDriver ? Colors.blue : (markerColor ?? Colors.grey),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 4,
              ),
            ],
          ),
          child: const Icon(
            Icons.directions_bus,
            color: Colors.white,
            size: 24,
          ),
        ),
      ),
    );
  }

  Marker _buildLocationMarker(LatLng position, Color color, String label) {
    return Marker(
      point: position,
      width: 120,
      height: 70,
      child: Column(
        children: [
          Icon(Icons.location_on, color: color, size: 30),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Marker _buildPickupMarker(LatLng position, String name) {
    return Marker(
      point: position,
      width: 120,
      height: 90,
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
            const SizedBox(height: 5), // Adjusted to 5 for better spacing
            Text(
              name,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Polyline> _buildPickupConnections() {
    final polylines = <Polyline>[];
    if (startLocation != null) {
      for (var point in pickupPoints) {
        try {
          final lat = double.parse(point.latitude);
          final lng = double.parse(point.longitude);
          polylines.add(
            Polyline(
              points: [startLocation!, LatLng(lat, lng)],
              color: Colors.orange.withOpacity(0.5),
              strokeWidth: 2,
            ),
          );
        } catch (e) {
          debugPrint('Error creating pickup connection: $e');
        }
      }
    }
    return polylines;
  }
}
