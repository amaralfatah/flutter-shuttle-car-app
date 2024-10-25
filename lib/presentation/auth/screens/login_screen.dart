import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/data/datastores/auth_local_datastore.dart';
import 'package:shuttle_car/data/models/requests/login_request_model.dart';
import 'package:shuttle_car/input_base_url.dart';
import 'package:shuttle_car/presentation/auth/bloc/login/login_bloc.dart';
import 'package:shuttle_car/presentation/auth/widgets/all_ready_account_check.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/core/components/custom_text_field.dart';

import 'package:shuttle_car/presentation/driver/home/screens/main_screen.dart'
    as driverMain;
import 'package:shuttle_car/presentation/user/home/screens/main_screen.dart'
    as userMain;

import 'package:shuttle_car/presentation/auth/screens/forgot_password_screen.dart';
import 'package:shuttle_car/presentation/auth/screens/register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isObscure = true;

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned(
            top: -150,
            left: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                color: Color.fromRGBO(0, 128, 255, 0.4),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: -50,
            left: -160,
            child: Container(
              width: 250,
              height: 250,
              decoration: const BoxDecoration(
                color: Color.fromRGBO(0, 128, 255, 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Center(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60.0),
                  const Text(
                    'Masuk',
                    style: TextStyle(
                      fontSize: 34.0,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'Selamat datang kembali, silakan login untuk melanjutkan.',
                    style: TextStyle(
                      fontSize: 16.0,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 50.0),
                  CustomTextField(
                    controller: emailController,
                    hintText: 'Email',
                    icon: Icons.email_outlined,
                  ),
                  const SizedBox(height: 20.0),
                  CustomTextField(
                    controller: passwordController,
                    hintText: 'Kata Sandi',
                    icon: Icons.lock_outline,
                    isPassword: true,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const ForgotPasswordScreen()));
                      },
                      child: const Text(
                        'Lupa Kata Sandi?',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30.0),

                  // BLOC login
                  BlocConsumer<LogInBloc, LogInState>(
                    builder: (context, state) {
                      return state.maybeWhen(
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                        orElse: () {
                          return Column(
                            children: [
                              PrimaryButton(
                                onPress: () {
                                  final email = emailController.text.trim();
                                  final password =
                                      passwordController.text.trim();

                                  if (email.isEmpty || password.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                          content: Text(
                                              "Email dan password tidak boleh kosong")),
                                    );
                                    return;
                                  }

                                  final requestData = LogInRequestModel(
                                      email: email, password: password);

                                  // Simpan email ke SharedPreferences
                                  AuthLocalDatastore()
                                      .setEmail(requestData.email)
                                      .then((_) {
                                    print(
                                        'Email berhasil disimpan: ${requestData.email}');
                                  }).catchError((error) {
                                    print('Gagal menyimpan email: $error');
                                  });

                                  context
                                      .read<LogInBloc>()
                                      .add(LogInEvent.login(requestData));
                                },
                                text: 'Login',
                              ),
                            ],
                          );
                        },
                      );
                    },
                    listener: (context, state) {
                      state.maybeWhen(
                        success: (response) {
                          String token = response.token!;
                          String role = response.role!; // Tambahkan peran

                          AuthLocalDatastore().setTokenAndRole(
                              token, role); // Simpan token dan peran

                          if (role == 'user') {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const userMain.MainScreen(),
                              ),
                            );
                          } else if (role == 'driver') {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    const driverMain.MainScreen(),
                              ),
                            );
                          }
                        },
                        error: (message) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: const Text("Login Gagal"),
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

                  const SizedBox(height: 25.0),
                  Align(
                    alignment: Alignment.center,
                    child: AccountCheck(
                      isLogin: true,
                      onPress: () {
                        Navigator.push(context, MaterialPageRoute(
                          builder: (context) {
                            return const RegisterScreen();
                          },
                        ));
                      },
                    ),
                  ),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const InputBaseUrl()));
                      },
                      child: const Text(
                        'input base url',
                        style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            fontSize: 25),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
