// widgets/map_controls.dart

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapControls extends StatelessWidget {
  final MapController mapController;
  final LatLng? myPoint;
  final VoidCallback onZoomIn;
  final VoidCallback onZoomOut;
  final VoidCallback onCenterPosition;

  const MapControls({
    Key? key,
    required this.mapController,
    required this.myPoint,
    required this.onZoomIn,
    required this.onZoomOut,
    required this.onCenterPosition,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        FloatingActionButton(
          heroTag: 'centerPosition',
          onPressed: onCenterPosition,
          backgroundColor: Colors.white,
          child: const Icon(
            Icons.my_location,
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
