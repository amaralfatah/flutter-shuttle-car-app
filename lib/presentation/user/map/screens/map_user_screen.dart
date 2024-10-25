// map_user_screen.dart
import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';
import 'package:shuttle_car/data/models/responses/trips_response_by_uuid.dart';
import 'package:shuttle_car/presentation/user/map/widgets/error_overlay.dart';
import 'package:shuttle_car/presentation/user/map/widgets/loading_overlay.dart';
import 'package:shuttle_car/presentation/user/map/widgets/map_controls.dart';
import 'package:shuttle_car/presentation/user/map/widgets/map_layer_user.dart';
import 'package:shuttle_car/presentation/user/map/widgets/route_info_panel.dart';

import '../../../auth/bloc/tripsByUuid/trips_by_uuid_bloc.dart';

extension BlocExt on BuildContext {
  TripsByUuidBloc get tripsByUuidBloc => read<TripsByUuidBloc>();
}

class MapScreenUser extends StatefulWidget {
  final String uuidTrips;

  const MapScreenUser({super.key, required this.uuidTrips});

  @override
  State<MapScreenUser> createState() => _MapScreenUserState();
}

class _MapScreenUserState extends State<MapScreenUser> {
  final MapController mapController = MapController();
  Timer? locationUpdateTimer;
  LatLng? startLocation;
  LatLng? endLocation;
  List<LatLng> routePoints = [];
  double zoomLevel = 15;
  bool isLoading = true;
  String? errorMessage;
  Response? currentTripData;

  @override
  void initState() {
    super.initState();
    // Menggunakan microtask untuk menghindari setState during build
    Future.microtask(() {
      _initializeMap();
      _startLocationUpdateTimer();
    });
  }

  void _startLocationUpdateTimer() {
    locationUpdateTimer?.cancel();
    locationUpdateTimer =
        Timer.periodic(const Duration(seconds: 15), (_) => _updateTripData());
  }

  Future<void> _updateTripData() async {
    if (!mounted) return;
    _fetchTripData();
  }

  Future<void> _initializeMap() async {
    if (!mounted) return;
    try {
      _fetchTripData();
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'Failed to initialize map: $e';
        isLoading = false;
      });
    }
  }

  void _fetchTripData() {
    if (!mounted) return;
    context.read<TripsByUuidBloc>().add(
          TripsByUuIdEvent.fetchTripsByUuid(widget.uuidTrips),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<TripsByUuidBloc, TripsByUuIdState>(
        listener: (context, state) {
          state.maybeWhen(
            success: (trips) {
              if (trips.response.isNotEmpty) {
                _processTripsData(trips.response[0]);
              }
            },
            error: (message) {
              if (mounted) {
                setState(() {
                  errorMessage = message;
                  isLoading = false;
                });
              }
            },
            orElse: () {},
          );
        },
        builder: (context, state) {
          return Stack(
            children: [
              state.when(
                initial: () => const Center(child: LoadingOverlay()),
                loading: () => const Center(child: LoadingOverlay()),
                success: (trips) {
                  if (trips.response.isEmpty) {
                    return const Center(child: Text('No trip data available'));
                  }
                  return MapLayerUser(
                    mapController: mapController,
                    startLocation: startLocation,
                    endLocation: endLocation,
                    routePoints: routePoints,
                    zoomLevel: zoomLevel,
                    tripData: trips.response[0],
                  );
                },
                error: (message) => Center(
                  child: ErrorOverlay(
                    message: message,
                    onRetry: _initializeMap,
                  ),
                ),
              ),
              if (state.maybeWhen(
                success: (trips) => trips.response.isNotEmpty,
                orElse: () => false,
              ))
                RouteInfoPanel(
                  tripData: state.maybeWhen(
                    success: (trips) => trips.response[0],
                    orElse: () => null,
                  ),
                  routePoints: routePoints,
                ),
              if (!state.maybeWhen(
                error: (_) => true,
                orElse: () => false,
              ))
                Positioned(
                  right: 16,
                  bottom: MediaQuery.of(context).size.height * 0.05,
                  child: MapControls(
                    mapController: mapController,
                    startLocation: startLocation,
                    onZoomIn: () => _updateZoom(1),
                    onZoomOut: () => _updateZoom(-1),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _processTripsData(Response tripData) {
    if (!mounted) return;

    try {
      final startLat = double.parse(tripData.originLat);
      final startLng = double.parse(tripData.originLong);
      final endLat = double.parse(tripData.destLat);
      final endLng = double.parse(tripData.destLong);

      // Menggunakan satu setState untuk menghindari multiple rebuilds
      setState(() {
        currentTripData = tripData;
        startLocation = LatLng(startLat, startLng);
        endLocation = LatLng(endLat, endLng);
        isLoading = false;
      });

      if (routePoints.isEmpty) {
        _fetchRouteAndCreatePolyline(
          LatLng(startLat, startLng),
          LatLng(endLat, endLng),
        );
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'Error processing trip data: $e';
        isLoading = false;
      });
    }
  }

  void _updateZoom(int direction) {
    if (!mounted || startLocation == null) return;

    setState(() {
      zoomLevel = (zoomLevel + direction).clamp(5.0, 18.0);
      mapController.move(startLocation!, zoomLevel);
    });
  }

  Future<void> _fetchRouteAndCreatePolyline(LatLng start, LatLng end) async {
    if (!mounted) return;

    try {
      final url = Uri.parse(
        'http://router.project-osrm.org/route/v1/driving/'
        '${start.longitude},${start.latitude};'
        '${end.longitude},${end.latitude}'
        '?steps=true&geometries=geojson&overview=full',
      );

      final response = await http.get(url);
      if (!mounted) return;

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as Map<String, dynamic>;
        final points = await compute<Map<String, dynamic>, List<LatLng>>(
          (message) => _parseRoute(message),
          data,
        );

        if (!mounted) return;

        // Update state dan fit bounds dalam satu frame
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          setState(() {
            routePoints = points;
          });

          if (points.isNotEmpty) {
            final bounds = LatLngBounds.fromPoints(points);
            mapController.fitCamera(
              CameraFit.bounds(
                bounds: bounds,
                padding: const EdgeInsets.all(50.0),
              ),
            );
          }
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'Error fetching route: $e';
      });
    }
  }

  static List<LatLng> _parseRoute(Map<String, dynamic> data) {
    try {
      debugPrint('Parsing route data: ${json.encode(data)}');

      if (data['routes'] == null || (data['routes'] as List).isEmpty) {
        debugPrint('No routes found in data');
        return [];
      }

      final route = data['routes'][0];
      if (route['geometry'] == null) {
        debugPrint('No geometry found in route');
        return [];
      }

      final geometry = route['geometry'];
      final coordinates = geometry['coordinates'] as List;

      debugPrint('Found ${coordinates.length} coordinates');

      return coordinates.map((coord) {
        if (coord is List && coord.length >= 2) {
          final lng = (coord[0] is num) ? (coord[0] as num).toDouble() : 0.0;
          final lat = (coord[1] is num) ? (coord[1] as num).toDouble() : 0.0;
          return LatLng(lat, lng);
        }
        return const LatLng(0, 0);
      }).toList();
    } catch (e) {
      debugPrint('Error parsing route: $e');
      return [];
    }
  }

  @override
  void dispose() {
    locationUpdateTimer?.cancel();
    mapController.dispose();
    super.dispose();
  }
}
