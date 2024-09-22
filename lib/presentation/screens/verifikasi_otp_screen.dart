import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:shuttle_car/presentation/widgets/button/primary_button.dart';

import '../../routes/app_routes.dart';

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
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                'Kode OTP',
                style: TextStyle(
                  fontSize: 30.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2.0),
              const Text(
                'Masukan kode OTP yang telah dikirim ke email anda',
                style: TextStyle(fontSize: 14.0),
              ),
              const SizedBox(
                height: 24,
              ),
              OtpTextField(
                numberOfFields: 6,
                borderColor: Colors.blue,
                showFieldAsBox: true,
                onCodeChanged: (String code) {},
                onSubmit: (String verificationCode) {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text("Verification Code"),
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
