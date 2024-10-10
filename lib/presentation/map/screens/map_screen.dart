import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({
    super.key,
    required this.originLat,
    required this.originLong,
    required this.destLat,
    required this.destLong,
    required this.vehiclesLat,
    required this.vehiclesLong,
  });

  final String originLat;
  final String originLong;
  final String destLat;
  final String destLong;
  final String vehiclesLat;
  final String vehiclesLong;

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final locationController = Location();

  late LatLng googlePlex;
  late LatLng mountainView;
  late LatLng vehiclesLocation;
  LatLng? currentPosition;

  Set<Polyline> _polylines = {};
  BitmapDescriptor? carIcon;

  @override
  void initState() {
    super.initState();

    // Menggunakan nilai dari parameter constructor
    googlePlex =
        LatLng(double.parse(widget.originLat), double.parse(widget.originLong));
    mountainView =
        LatLng(double.parse(widget.destLat), double.parse(widget.destLong));

    vehiclesLocation =
        LatLng(double.parse(widget.destLat), double.parse(widget.destLong));

    fetchLocationUpdates();
    _setPolylines();
    _setCarIcon();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        body: currentPosition == null
            ? const Center(child: CircularProgressIndicator())
            : GoogleMap(
                mapType: MapType.normal,
                initialCameraPosition: CameraPosition(
                  target: googlePlex,
                  zoom: 13,
                ),
                markers: {
                  Marker(
                    markerId: const MarkerId('currentLocation'),
                    icon: BitmapDescriptor.defaultMarker,
                    position: currentPosition!,
                  ),
                  Marker(
                    markerId: const MarkerId('sourceLocation'),
                    icon: BitmapDescriptor.defaultMarker,
                    position: googlePlex,
                  ),
                  Marker(
                    markerId: const MarkerId('destinationLocation'),
                    icon: BitmapDescriptor.defaultMarker,
                    position: mountainView,
                  ),
                  Marker(
                    markerId: const MarkerId('vehiclesLocation'),
                    icon: BitmapDescriptor.defaultMarker,
                    position: vehiclesLocation,
                  ),
                },
                polylines: _polylines,
              ),
      );

  Future<void> fetchLocationUpdates() async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    serviceEnabled = await locationController.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await locationController.requestService();
    }

    permissionGranted = await locationController.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await locationController.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }

    locationController.onLocationChanged.listen((currentLocation) {
      if (currentLocation.latitude != null &&
          currentLocation.longitude != null) {
        setState(() {
          currentPosition = LatLng(
            currentLocation.latitude!,
            currentLocation.longitude!,
          );
        });
      }
    });
  }

  void _setPolylines() {
    List<LatLng> polylineCoordinates = [
      googlePlex,
      mountainView,
    ];

    setState(() {
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: polylineCoordinates,
          color: Colors.blue,
          width: 5,
        ),
      );
    });
  }

  Future<void> _setCarIcon() async {
    // Memuat ikon mobil
    carIcon = await BitmapDescriptor.fromAssetImage(
      const ImageConfiguration(
          size: Size(3, 30)), // Atur ukuran sesuai kebutuhan
      'assets/images/icon_cars.png',
    );
    setState(() {}); // Memperbarui tampilan setelah ikon dimuat
  }
}
