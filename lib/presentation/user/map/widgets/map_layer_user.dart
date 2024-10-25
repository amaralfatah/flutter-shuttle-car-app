// widgets/map_layer_user.dart
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:shuttle_car/data/models/responses/trips_response_by_uuid.dart';

class MapLayerUser extends StatelessWidget {
  final MapController mapController;
  final LatLng? startLocation;
  final LatLng? endLocation;
  final List<LatLng> routePoints;
  final Response? tripData;
  final double zoomLevel;

  const MapLayerUser({
    super.key,
    required this.mapController,
    required this.startLocation,
    required this.endLocation,
    required this.routePoints,
    required this.tripData,
    required this.zoomLevel,
  });

  @override
  Widget build(BuildContext context) {
    if (startLocation == null) return const SizedBox.shrink();

    debugPrint('Building MapLayerUser with ${routePoints.length} route points');

    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: startLocation!,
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
                borderStrokeWidth: 0, // Hilangkan border
              ),
            ],
          ),
        MarkerLayer(
          markers: _buildMarkers(),
        ),
      ],
    );
  }

  List<Marker> _buildMarkers() {
    final markers = <Marker>[];

    // Start Location Marker
    if (startLocation != null) {
      markers.add(_buildLocationMarker(
        startLocation!,
        const Color(0xFF4CAF50), // Warna hijau untuk pickup
        'Pick Up Location',
      ));
    }

    // End Location Marker
    if (endLocation != null) {
      markers.add(_buildLocationMarker(
        endLocation!,
        const Color(0xFFFF4646), // Warna merah untuk destination
        'Destination',
      ));
    }

    // Driver Markers
    if (tripData != null) {
      for (var driver in tripData!.destinationRider) {
        try {
          final lat = double.parse(driver.vehiclesRider.vehicles.latitude);
          final lng = double.parse(driver.vehiclesRider.vehicles.longitude);
          markers.add(_buildDriverMarker(LatLng(lat, lng)));
        } catch (e) {
          debugPrint('Error creating driver marker: $e');
        }
      }

      // Pickup Points
      for (var point in tripData!.pickupPoints) {
        try {
          final lat = double.parse(point.latitude);
          final lng = double.parse(point.longitude);
          markers.add(_buildPickupPointMarker(
            LatLng(lat, lng),
            point.nameLocation,
          ));
        } catch (e) {
          debugPrint('Error creating pickup point marker: $e');
        }
      }
    }

    return markers;
  }

  Marker _buildLocationMarker(LatLng position, Color color, String label) {
    return Marker(
      point: position,
      width: 140, // Memperbesar width
      height: 90, // Memperbesar height
      child: Column(
        mainAxisSize: MainAxisSize.min, // Penting: menggunakan minimal space
        children: [
          Icon(Icons.location_on, color: color, size: 30),
          const SizedBox(height: 4), // Mengurangi space
          Container(
            constraints:
                const BoxConstraints(maxWidth: 120), // Membatasi lebar maksimal
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11, // Mengurangi ukuran font
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 2, // Mengizinkan 2 baris
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Marker _buildDriverMarker(LatLng position) {
    return Marker(
      point: position,
      width: 40,
      height: 40,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue,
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
    );
  }

  Marker _buildPickupPointMarker(LatLng position, String name) {
    return Marker(
      point: position,
      width: 140, // Memperbesar width
      height: 90, // Memperbesar height
      child: Column(
        mainAxisSize: MainAxisSize.min, // Penting: menggunakan minimal space
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.flag, color: Colors.orange, size: 24),
          ),
          const SizedBox(height: 4), // Mengurangi space
          Container(
            constraints:
                const BoxConstraints(maxWidth: 120), // Membatasi lebar maksimal
            margin: const EdgeInsets.only(top: 2), // Mengurangi margin
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              name,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11, // Mengurangi ukuran font
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              maxLines: 2, // Mengizinkan 2 baris
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
