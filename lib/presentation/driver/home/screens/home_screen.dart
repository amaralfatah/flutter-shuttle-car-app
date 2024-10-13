import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/core/constants/text_styles.dart';
import 'package:shuttle_car/presentation/driver/home/widgets/header_home_widget.dart';
import 'package:shuttle_car/presentation/driver/home/widgets/schedule_card_widget.dart';
import 'package:shuttle_car/presentation/driver/map/screens/map_driver_screen.dart';
import 'package:shuttle_car/routes/app_routes.dart';

import '../../../auth/bloc/profile/profile_bloc.dart';
import '../../../auth/bloc/trips/trips_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Trigger the fetch profile event when the screen is loaded
    context.read<ProfileBloc>().add(const ProfileEvent.fetchProfile());
    context.read<TripsBloc>().add(const TripsEvent.fetchTrips());
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom + 80;
    return Scaffold(
      backgroundColor: AppColors.softGrey,
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: bottomPadding),
        child: Column(
          children: [
            BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const Center(child: Text('No Profile')),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (profileResponseModel) => HeaderHomeWidget(
                    name: profileResponseModel.name,
                    avatarPath: profileResponseModel.photo,
                  ),
                  error: (message) => Center(child: Text(message)),
                );
              },
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daftar Menu',
                    style: AppTextStyles.section,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.pushNamed(context, AppRoutes.ticket);
                          },
                          child: Container(
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  AppColors.darkPrimary,
                                  AppColors.primary,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: const Center(
                              child: Text(
                                'Jadwal',
                                style: AppTextStyles.button,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              width: 1,
                              color: AppColors.silverPrimary,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.05),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Total',
                                        style: AppTextStyles.bodyText.copyWith(
                                          fontSize: 10,
                                        ),
                                      ),
                                      Text(
                                        'Perjalanan',
                                        style: AppTextStyles.bodyText.copyWith(
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Spacer(),
                                  Text(
                                    '29',
                                    style: AppTextStyles.section.copyWith(
                                      fontSize: 20,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // const SizedBox(height: 24),
                  BlocBuilder<TripsBloc, TripsState>(
                    builder: (context, state) {
                      return state.when(
                        initial: () =>
                            const Center(child: Text('Initial State')),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        success: (tripsResponseModel) {
                          final trips = tripsResponseModel.response;

                          return ListView.builder(
                            itemCount: trips.length,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              final trip = trips[index];

                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => MapScreenDrivers(
                                        uuidTrips: trips[index].uuid,
                                        // originLat: trips[index].originLat,
                                        // originLong: trips[index].originLong,
                                        // destLat: trips[index].destLat,
                                        // destLong: trips[index].destLong,
                                        // vehiclesLat: trips[index]
                                        //         .destinationRider
                                        //         .isNotEmpty
                                        //     ? trips[index]
                                        //         .destinationRider[0]
                                        //         .vehiclesRider
                                        //         .vehicles
                                        //         .latitude
                                        //     : '', // Menangani kendaraan yang mungkin tidak ada
                                        // vehiclesLong: trips[index]
                                        //         .destinationRider
                                        //         .isNotEmpty
                                        //     ? trips[index]
                                        //         .destinationRider[0]
                                        //         .vehiclesRider
                                        //         .vehicles
                                        //         .longitude
                                        //     : '', // Menangani kendaraan yang mungkin tidak ada
                                        // uuidVehicleRider: trips[index]
                                        //         .destinationRider
                                        //         .isNotEmpty
                                        //     ? trips[index]
                                        //         .destinationRider[0]
                                        //         .vehiclesRider
                                        //         .vehicles
                                        //         .uuid
                                        //     : '', // Mengambil UUID kendaraan
                                        // pickupPoints: trips[index]
                                        //     .pickupPoints, // Membawa list pickup points
                                        // vehicleRider: trips[index]
                                        //         .destinationRider
                                        //         .isNotEmpty
                                        //     ? [
                                        //         trips[index]
                                        //             .destinationRider[0]
                                        //             .vehiclesRider
                                        //       ] // Mengubah ke List<VehiclesRider>
                                        //     : [],
                                      ),
                                    ),
                                  );
                                },
                                child: Column(
                                  children: [
                                    ScheduleCardWidget(
                                      startLocation: trip.originName,
                                      endLocation: trip.destName,
                                      isDriverTrip: true,
                                      timeStart:
                                          '12:00 AM', // Sesuaikan waktu sesuai data Anda
                                      timeEnd:
                                          '12:00 PM', // Sesuaikan waktu sesuai data Anda
                                      icon: Icons.bus_alert_outlined,
                                    ),
                                    const SizedBox(height: 16),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                        error: (message) => Center(child: Text(message)),
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    'Info Terbaru',
                    style: AppTextStyles.section,
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 1,
                    ),
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 3,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(14.0),
                          child: Image.asset('assets/images/logo.jpeg'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
