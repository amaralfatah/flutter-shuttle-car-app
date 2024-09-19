import 'package:flutter/material.dart';
import 'package:shuttle_car/core/config/colors.dart';
import 'package:shuttle_car/core/config/text_styles.dart';
import 'package:shuttle_car/presentation/widgets/card/transaction_card_widget.dart';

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
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Success Card
            TransactionCard(
              status: 'Batal',
              bookingCode: 'SG9760T',
              busName: 'BUS SINAR MAS',
              routeStart: 'Jember',
              routeEnd: 'Surabaya',
              totalPrice: 'Rp 80.000',
            ),
            SizedBox(height: 18),
            // Failed Card
            TransactionCard(
              status: 'Lunas',
              bookingCode: 'LJ1877H',
              busName: 'BUS LANCAR JAYA',
              routeStart: 'Jember',
              routeEnd: 'Surabaya',
              totalPrice: 'Rp 75.000',
            ),
          ],
        ),
      ),
    );
  }
}
