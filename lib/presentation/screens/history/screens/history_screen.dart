import 'package:flutter/material.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/core/constants/text_styles.dart';

import '../../../history/widgets/transaction_card_widget.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Riwayat Transaksi',
          style: AppTextStyles.appBar,
        ),
        backgroundColor: AppColors.primary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: const [
            TransactionCard(
              status: 'Batal',
              bookingCode: 'SG9760T',
              busName: 'BUS SINAR MAS',
              routeStart: 'Jember',
              routeEnd: 'Surabaya',
              totalPrice: 'Rp 80.000',
            ),
            const SizedBox(height: 18),
            TransactionCard(
              status: 'Lunas',
              bookingCode: 'LJ1877H',
              busName: 'BUS LANCAR JAYA',
              routeStart: 'Jember',
              routeEnd: 'Surabaya',
              totalPrice: 'Rp 75.000',
            ),
            const SizedBox(height: 18),
          ],
        ),
      ),
    );
  }
}
