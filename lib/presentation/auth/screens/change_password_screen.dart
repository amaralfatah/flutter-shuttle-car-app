import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/presentation/auth/widgets/showMessageAlertDialog.dart';
import '../../../core/components/custom_text_field.dart';
import '../../../data/datastores/auth_local_datastore.dart';
import '../../../data/models/requests/change_password_request_model.dart';
import '../bloc/forgotPassword/changePassword/change_password_bloc.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  TextEditingController newPasswordController = TextEditingController();
  TextEditingController confirmNewPasswordController = TextEditingController();

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Ubah Kata Sandi',
                style: TextStyle(
                  fontSize: 28.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8.0),
              const Text(
                'Silakan mengisi kata sandi baru dan konfirmasi',
                style: TextStyle(fontSize: 14.0),
              ),
              const SizedBox(height: 20.0),
              CustomTextField(
                controller: newPasswordController,
                hintText: 'Kata Sandi Baru',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              CustomTextField(
                controller: confirmNewPasswordController,
                hintText: 'Konfirmasi Kata Sandi Baru',
                icon: Icons.lock_outline,
                isPassword: true,
              ),
              const SizedBox(height: 20.0),
              BlocConsumer<ChangePasswordBloc, ChangePasswordState>(
                listener: (context, state) {
                  state.maybeWhen(
                    success: (response) {
                      // Menampilkan dialog sukses
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text("Kata Sandi Berhasil Diubah"),
                            content: const Text(
                                'Kata sandi Anda telah berhasil diubah.'),
                            actions: [
                              TextButton(
                                onPressed: () {
                                  Navigator.of(context).pop(); // Tutup dialog
                                  Navigator.pop(
                                      context); // Kembali ke layar sebelumnya
                                },
                                child: const Text("OK"),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    error: (message) {
                      // Menampilkan dialog error
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            title: const Text("Gagal Mengubah Kata Sandi"),
                            content: Text(message),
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
                    },
                    orElse: () {},
                  );
                },
                builder: (context, state) {
                  return state.maybeWhen(
                    loading: () =>
                        const Center(child: CircularProgressIndicator()),
                    orElse: () {
                      return PrimaryButton(
                        onPress: () async {
                          final newPassword = newPasswordController.text.trim();
                          final confirmPassword =
                              confirmNewPasswordController.text.trim();

                          if (newPassword.isEmpty || confirmPassword.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text("Kata sandi tidak boleh kosong")),
                            );
                            return;
                          }

                          if (newPassword != confirmPassword) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text(
                                      "Kata sandi dan konfirmasi tidak sama")),
                            );
                            return;
                          }
                          final otpString = await AuthLocalDatastore().getOtp();
                          // if (otpString != null) {
                          // final storedOtp = int.parse(otpString);
                          final requestData = ChangePasswordRequestModel(
                            password: newPassword,
                            otp: otpString!, // Tambahkan OTP yang disimpan
                          );
                          context.read<ChangePasswordBloc>().add(
                              ChangePasswordEvent.changePassword(requestData));
                          // }
                          // else {
                          //   // Tangani kasus ketika OTP tidak ada
                          //   ScaffoldMessenger.of(context).showSnackBar(
                          //     const SnackBar(
                          //         content: Text("OTP tidak ditemukan")),
                          //   );
                          // }
                        },
                        text: 'Ubah Kata Sandi',
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
