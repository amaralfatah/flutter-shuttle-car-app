import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/widgets/button/primary_button.dart';
import 'package:shuttle_car/presentation/widgets/textField/custom_text_field.dart';
import 'package:shuttle_car/routes/app_routes.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacementNamed(context, AppRoutes.login);
          },
        ),
        // title: const Text('Lupa Kata Sandi'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            const Text(
              'Lupa Kata Sandi',
              style: TextStyle(
                fontSize: 30.0,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2.0),
            const Text(
              'Masukan email anda untuk melakukan mengatur ulang kata sandi',
              style: TextStyle(fontSize: 14.0),
            ),
            const SizedBox(height: 15),
            const CustomTextField(
              hintText: 'Email',
              icon: Icons.email_outlined,
            ),
            const SizedBox(height: 20),
            PrimaryButton(
              onPress: () {
                Navigator.pushReplacementNamed(
                    context, AppRoutes.verifikasiOtp);
              },
              text: 'Verifikasi Email',
            ),
          ],
        ),
      ),
    );
  }
}
