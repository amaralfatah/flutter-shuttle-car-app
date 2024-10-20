import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/core/constants/colors.dart';

import '../../../routes/app_routes.dart';

class VerifikasiOtpScreen extends StatefulWidget {
  const VerifikasiOtpScreen({super.key});

  @override
  State<VerifikasiOtpScreen> createState() => _VerifikasiOtpScreenState();
}

class _VerifikasiOtpScreenState extends State<VerifikasiOtpScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacementNamed(context, AppRoutes.forgotPassword);
          },
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                'Masukan kode OTP yang sudah kamu terima untuk verifikasi',
                style: TextStyle(
                  fontSize: 26.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 30.0),
              const Center(
                child: Text(
                  'Tidak mendapatkan code?',
                  style: TextStyle(
                    color: AppColors.darkGrey,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(
                height: 8,
              ),
              const Center(
                child: Text(
                  'Kirim ulang kode?',
                  style: TextStyle(
                    color: Colors.blue,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.blue,
                  ),
                ),
              ),
              const SizedBox(
                height: 24,
              ),
              OtpTextField(
                numberOfFields: 4,
                borderColor: Colors.blue,
                focusedBorderColor: Colors.blue,
                showFieldAsBox: true,
                textStyle: const TextStyle(
                  color: Colors.black, // Warna teks di dalam field
                ),
                onCodeChanged: (String code) {},
                onSubmit: (String verificationCode) {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("Verification Code"),
                          content: Text('Code entered is $verificationCode'),
                        );
                      });
                },
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                onPress: () {
                  Navigator.pushReplacementNamed(
                    context,
                    AppRoutes.changePassword,
                  );
                },
                text: 'Verifikasi OTP',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
