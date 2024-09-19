import 'package:flutter/material.dart';
import 'package:shuttle_car/core/config/colors.dart';
import 'package:shuttle_car/core/config/text_styles.dart';
import 'package:shuttle_car/presentation/widgets/header/header_home_widget.dart';
import 'package:shuttle_car/presentation/widgets/card/schedule_card_widget.dart';
import 'package:shuttle_car/routes/app_routes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const HeaderHomeWidget(
              name: 'Amar Al Fatah',
              avatarPath: 'assets/images/logo.jpeg',
            ),
            const SizedBox(
              height: 24,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
              ),
              child: Column(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Daftar Menu',
                        style: AppTextStyles.section,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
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
                                ),
                                child: const Center(
                                  child: Text(
                                    'Tiket',
                                    style: AppTextStyles.button,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Expanded(
                            child: Container(
                              height: 60,
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  width: 1,
                                  color: AppColors.silverPrimary,
                                ),
                              ),
                              child: Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(14.0),
                                  child: Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text(
                                            'Total',
                                            style:
                                                AppTextStyles.bodyText.copyWith(
                                              fontSize: 10,
                                            ),
                                          ),
                                          Text(
                                            'Perjalanan',
                                            style:
                                                AppTextStyles.bodyText.copyWith(
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Text(
                                        '29', // Change this value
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
                      const SizedBox(
                        height: 24,
                      ),
                      const ScheduleCardWidget(
                        startLocation: 'Jember',
                        endLocation: 'Surabaya',
                        timeStart: '12:00 AM',
                        timeEnd: '12:00 PM',
                        icon: Icons.bus_alert_outlined,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      const ScheduleCardWidget(
                        startLocation: 'Jember',
                        endLocation: 'Surabaya',
                        timeStart: '12:00 AM',
                        timeEnd: '12:00 PM',
                        icon: Icons.car_crash_outlined,
                      ),
                      const SizedBox(
                        height: 24,
                      ),
                      const Text(
                        'Info Terbaru',
                        style: AppTextStyles.section,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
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
                                  color: Colors.black.withOpacity(0.2),
                                  spreadRadius: 1,
                                  blurRadius: 3,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Padding(
                                padding: const EdgeInsets.all(14.0),
                                child: Image.asset('assets/images/logo.jpeg')),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
