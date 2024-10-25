// widgets/map_controls.dart

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

// widgets/map_controls.dart
class MapControls extends StatelessWidget {
  final MapController mapController;
  final LatLng? startLocation;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;

  const MapControls({
    Key? key,
    required this.mapController,
    required this.startLocation,
    required this.onZoomIn,
    required this.onZoomOut,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          heroTag: 'centerLocation',
          onPressed: () {
            if (startLocation != null) {
              mapController.move(startLocation!, 15);
            }
          },
          backgroundColor: Colors.white,
          child: const Icon(
            Icons.location_searching,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 8),
        FloatingActionButton(
          heroTag: 'zoomIn',
          onPressed: onZoomIn,
          backgroundColor: Colors.white,
          child: const Icon(
            Icons.add,
            color: Colors.blue,
          ),
        ),
        const SizedBox(height: 8),
        FloatingActionButton(
          heroTag: 'zoomOut',
          onPressed: onZoomOut,
          backgroundColor: Colors.white,
          child: const Icon(
            Icons.remove,
            color: Colors.blue,
          ),
        ),
      ],
    );
  }
}