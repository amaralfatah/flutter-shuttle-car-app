import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/core/components/custom_text_field.dart';
import 'package:shuttle_car/data/datastores/auth_local_datastore.dart';
import 'package:shuttle_car/data/models/requests/chek_email_reqeust_model.dart';
import 'package:shuttle_car/presentation/auth/screens/verifikasi_otp_screen.dart';
import 'package:shuttle_car/presentation/auth/widgets/showMessageAlertDialog.dart';
import 'package:shuttle_car/routes/app_routes.dart';

import '../bloc/forgotPassword/chekEmail/chek_email_bloc.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  TextEditingController emailController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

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
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // BLOC check email
            BlocConsumer<ChekEmailBloc, ChekEmailState>(
              builder: (context, state) {
                return state.maybeWhen(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  orElse: () {
                    return Column(
                      children: [
                        const SizedBox(height: 20),
                        const Center(
                          child: Text(
                            'Silkahkan masukkan email kamu yang terdaftar untuk mengganti password',
                            style: TextStyle(
                              fontSize: 20.0,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2.0),
                        const Center(
                          child: Text(
                            'Masukan email anda untuk melakukan mengatur ulang kata sandi',
                            style: TextStyle(fontSize: 14.0),
                          ),
                        ),
                        const SizedBox(height: 15),
                        CustomTextField(
                          controller: emailController,
                          hintText: 'Email',
                          icon: Icons.email_outlined,
                        ),
                        const SizedBox(height: 20),
                        PrimaryButton(
                          onPress: () {
                            final email = emailController.text.trim();
                            if (email.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Email tidak boleh kosong")),
                              );
                              return;
                            }

                            final requestData =
                                ChekEmailRequestModel(email: email);

                            context
                                .read<ChekEmailBloc>()
                                .add(ChekEmailEvent.chekEmail(requestData));
                          },
                          text: 'Verifikasi Email',
                        ),
                      ],
                    );
                  },
                );
              },
              listener: (context, state) {
                state.maybeWhen(
                  success: (response) {
                    if (response.otp != null) {
                      String? responseOtp = response.otp!;

                      print('ini otp anda : $responseOtp');
                      AuthLocalDatastore().setOtp(responseOtp);

                      showAlertDialogMessage(
                        context,
                        'kami telah mengirimkan code OTP ke email kamu, silahkan check email kamu',
                      );
                      Future.delayed(const Duration(seconds: 4), () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VerifikasiOtpScreen(),
                          ),
                        );
                      });
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("OTP tidak ditemukan."),
                        ),
                      );
                    }
                  },
                  error: (message) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return AlertDialog(
                          title: const Text("Cek Email Gagal"),
                          content: Text(message),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: const Text("Tutup"),
                            ),
                          ],
                        );
                      },
                    );
                  },
                  orElse: () {},
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
