import 'package:flutter/material.dart';
import 'package:shuttle_car/core/config/colors.dart';
import 'package:shuttle_car/core/config/text_styles.dart';

class TransactionCard extends StatelessWidget {
  final String status;
  final String bookingCode;
  final String busName;
  final String routeStart;
  final String routeEnd;
  final String totalPrice;

  const TransactionCard({
    Key? key,
    required this.status,
    required this.bookingCode,
    required this.busName,
    required this.routeStart,
    required this.routeEnd,
    required this.totalPrice,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Warna otomatis berdasarkan status
    Color statusColor;
    Color textColor;

    if (status.toLowerCase() == 'lunas') {
      statusColor = AppColors.softGreen;
      textColor = AppColors.lightGreen;
    } else if (status.toLowerCase() == 'batal') {
      statusColor = AppColors.softRed;
      textColor = AppColors.red;
    } else {
      // Default jika status tidak dikenal
      statusColor = Colors.grey.shade300;
      textColor = Colors.grey.shade600;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: const [
          BoxShadow(
            color: Color(0x19000000),
            blurRadius: 10,
            offset: Offset(0, 4),
            spreadRadius: 0,
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(
                  width: 0.3,
                  color: AppColors.secondary,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Text(
                        'Kode Pemesanan',
                        style: AppTextStyles.subtitle,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        bookingCode,
                        style: AppTextStyles.subtitle.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: statusColor,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      child: Center(
                        child: Text(
                          status,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 10,
                            fontFamily: 'Inter',
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Row(
                children: [
                  const Icon(
                    Icons.bus_alert_outlined,
                    size: 16,
                    color: AppColors.darkGrey,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    busName,
                    style: AppTextStyles.section.copyWith(
                      color: AppColors.darkGrey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Rute',
                        style: AppTextStyles.subtitle,
                      ),
                      const SizedBox(height: 5),
                      Row(
                        children: [
                          _buildRouteTag(routeStart),
                          const SizedBox(width: 5),
                          const Text('---->'),
                          const SizedBox(width: 5),
                          _buildRouteTag(routeEnd),
                        ],
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Total Harga',
                        style: AppTextStyles.subtitle.copyWith(
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        totalPrice,
                        style: AppTextStyles.price,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteTag(String route) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.softGrey,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 4,
        ),
        child: Text(
          route,
          style: AppTextStyles.subtitle,
        ),
      ),
    );
  }
}
