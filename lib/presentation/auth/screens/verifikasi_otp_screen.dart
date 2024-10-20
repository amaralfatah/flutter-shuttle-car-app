import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/data/datastores/auth_local_datastore.dart';
import 'package:shuttle_car/presentation/auth/screens/change_password_screen.dart';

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
                  'Tidak mendapatkan kode?',
                  style: TextStyle(
                    color: AppColors.darkGrey,
                    fontSize: 14.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 8),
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
              const SizedBox(height: 24),
              OtpTextField(
                numberOfFields: 6,
                borderColor: Colors.blue,
                focusedBorderColor: Colors.blue,
                showFieldAsBox: true,
                textStyle: const TextStyle(
                  color: Colors.black,
                ),
                onCodeChanged: (String code) {},
                onSubmit: (String verificationCode) {
                  verifyOtp(verificationCode);
                },
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                onPress: () {
                  // Anda mungkin ingin memanggil verifikasi di sini juga
                  // verifyOtp(otpController.text); // Jika Anda menggunakan TextEditingController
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

  // Method untuk memverifikasi OTP
  void verifyOtp(String inputOtp) async {
    // Tunggu hasil dari getOtp
    final storedOtp = await AuthLocalDatastore().getOtp();

    print('Stored OTP: $storedOtp');
    print('Input OTP: $inputOtp');

    // Perbandingan dengan trim
    if (storedOtp?.trim() == inputOtp.trim()) {
      // Jika OTP valid
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("OTP Valid"),
            content: const Text('OTP yang Anda masukkan valid.'),
            actions: [
              TextButton(
                onPressed: () {
                  // Navigator.of(context).pop(); // Tutup dialog
                  // Pindah ke ChangePasswordScreen setelah 4 detik
                  Future.delayed(const Duration(seconds: 2), () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ChangePasswordScreen(),
                      ),
                    );
                  });
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
    } else {
      // Jika OTP tidak valid
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("OTP Tidak Valid"),
            content: const Text('OTP yang Anda masukkan salah.'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Tutup dialog
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
    }
  }
}
