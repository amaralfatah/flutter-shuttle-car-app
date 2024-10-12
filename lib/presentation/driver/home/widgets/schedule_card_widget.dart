import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/core/constants/text_styles.dart';

class ScheduleCardWidget extends StatelessWidget {
  final String startLocation;
  final String endLocation;
  final bool isDriverTrip;
  final String timeStart;
  final String timeEnd;
  final IconData icon;

  const ScheduleCardWidget({
    super.key,
    required this.startLocation,
    required this.endLocation,
    required this.isDriverTrip,
    required this.timeStart,
    required this.timeEnd,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isDriverTrip ? AppColors.primary : AppColors.white,
        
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
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  startLocation,
                  style: AppTextStyles.bodyText.copyWith(fontSize: 14),
                ),
                Text(
                  endLocation,
                  style: AppTextStyles.bodyText.copyWith(fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Stack(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      timeStart,
                      style: AppTextStyles.time,
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 0.0),
                        child: Container(
                          height: 1,
                          color: AppColors.secondary,
                        ),
                      ),
                    ),
                    Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(
                        color: AppColors.secondary,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      timeEnd,
                      style: AppTextStyles.time,
                    ),
                  ],
                ),
                Positioned(
                  child: Align(
                    alignment: Alignment.center,
                    child: Icon(
                      icon,
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
