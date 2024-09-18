import 'package:flutter/material.dart';
import 'package:shuttle_car/core/config/colors.dart';
import 'package:shuttle_car/core/config/text_styles.dart';
import 'package:shuttle_car/presentation/widgets/header_home_widget.dart';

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
                        style: AppTextStyles.heading2,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 60,
                              decoration: BoxDecoration(
                                color: AppColors.primaryColor,
                                borderRadius: BorderRadius.circular(
                                    12), 
                              ),
                              child: const Center(
                                child: Text(
                                  'Tiket',
                                  style: AppTextStyles.buttonText,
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
                                            style: AppTextStyles.bodyText1
                                                .copyWith(
                                              fontSize: 10,
                                            ),
                                          ),
                                          Text(
                                            'Perjalanan',
                                            style: AppTextStyles.bodyText1
                                                .copyWith(
                                              fontSize: 10,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Text(
                                        '29',
                                        style: AppTextStyles.heading2.copyWith(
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
                      Container(
                        height: 60,
                        decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black
                                    .withOpacity(0.2), 
                                spreadRadius: 1, 
                                blurRadius: 3, 
                                offset:
                                    Offset(0, 3), 
                              ),
                            ]),
                        child: const Center(
                          child: Text(
                            'Tiket',
                            style: AppTextStyles.bodyText1,
                          ),
                        ),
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
