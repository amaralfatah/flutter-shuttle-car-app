import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/core/constants/text_styles.dart';
import 'package:shuttle_car/presentation/driver/home/widgets/header_home_widget.dart';
import 'package:shuttle_car/presentation/driver/home/widgets/schedule_card_widget.dart';
import 'package:shuttle_car/presentation/driver/map/screens/map_driver_screen.dart';
import 'package:shuttle_car/routes/app_routes.dart';

import '../../../../data/models/responses/profile_reponse_model.dart';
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
              builder: (context, profileState) {
                return profileState.when(
                  initial: () => const Center(child: Text('No Profile')),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (profileResponseModel) {
                    return Column(
                      children: [
                        HeaderHomeWidget(
                          name: profileResponseModel.name,
                          avatarPath: profileResponseModel.photo,
                        ),
                        const SizedBox(height: 24),
                        _buildMenu(),
                        _buildTripList(profileResponseModel),
                        const SizedBox(height: 20),
                        _buildRecentInfo(),
                      ],
                    );
                  },
                  error: (message) => Center(child: Text(message)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenu() {
    return Padding(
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
                            crossAxisAlignment: CrossAxisAlignment.start,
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
        ],
      ),
    );
  }

  Widget _buildTripList(ProfileResponseModel profileResponseModel) {
    return BlocBuilder<TripsBloc, TripsState>(
      builder: (context, tripsState) {
        return tripsState.when(
          initial: () => const Center(child: Text('Initial State')),
          loading: () => const Center(child: CircularProgressIndicator()),
          success: (tripsResponseModel) {
            final trips = tripsResponseModel.response;

            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
              ),
              child: ListView.builder(
                itemCount: trips.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  final trip = trips[index];
                  bool isDriverTrip = trip.destinationRider.any((rider) {
                    return rider.vehiclesRider.vehicles.driver.nik ==
                        profileResponseModel.nik;
                  });

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MapScreenDrivers(
                            uuidTrips: trip.uuid,
                          ),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        ScheduleCardWidget(
                          startLocation: trip.originName,
                          endLocation: trip.destName,
                          isDriverTrip: isDriverTrip,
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
              ),
            );
          },
          error: (message) => Center(child: Text(message)),
        );
      },
    );
  }

  Widget _buildRecentInfo() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Info Terbaru',
            style: AppTextStyles.section,
          ),
          const SizedBox(height: 16),
          // Menggunakan ListView untuk gulir horizontal
          SizedBox(
            height: 200, // Atur tinggi sesuai kebutuhan
            child: ListView.builder(
              padding: EdgeInsets.zero,
              scrollDirection: Axis.horizontal,
              itemCount: 10,
              itemBuilder: (context, index) {
                return Container(
                  width: 200, // Atur lebar sesuai kebutuhan
                  margin: const EdgeInsets.only(right: 16.0),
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
          ),
        ],
      ),
    );
  }
}
