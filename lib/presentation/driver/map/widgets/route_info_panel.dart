// route_info_panel.dart
import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:shuttle_car/data/models/responses/trips_response_by_uuid.dart';

// widgets/route_info_panel.dart
class RouteInfoPanel extends StatelessWidget {
  final Response? tripData;
  final List<LatLng> routePoints;

  const RouteInfoPanel({
    super.key,
    required this.tripData,
    required this.routePoints,
  });

  @override
  Widget build(BuildContext context) {
    if (tripData == null) return const SizedBox.shrink();

    return Container(
      margin: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        left: 16,
        right: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _buildInfoRow('Dari', tripData!.originName),
                const Divider(),
                _buildInfoRow('Ke', tripData!.destName),
                // const Divider(),
                // _buildInfoRow('Trip Status', _formatStatus(tripData!.status)),
                // const Divider(),
                // _buildInfoRow('Pickup Points',
                //     '${tripData!.pickupPoints.length} locations'),
                // if (routePoints.isNotEmpty) ...[
                //   const Divider(),
                //   _buildInfoRow('Est. Distance',
                //       '${_calculateDistance(routePoints).toStringAsFixed(1)} km'),
                // ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatStatus(String status) {
    return status.toLowerCase().capitalize();
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.grey.shade600,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  double _calculateDistance(List<LatLng> points) {
    double totalDistance = 0;
    for (var i = 0; i < points.length - 1; i++) {
      totalDistance += const Distance().as(
        LengthUnit.Kilometer,
        points[i],
        points[i + 1],
      );
    }
    return totalDistance;
  }
}

extension StringExtension on String {
  String capitalize() {
    return "${this[0].toUpperCase()}${substring(1)}";
  }
}
