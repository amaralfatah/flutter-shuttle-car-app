import 'package:flutter/material.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/presentation/auth/widgets/all_ready_account_check.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/core/components/custom_text_field.dart';
import 'package:shuttle_car/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isObscure = true;

  // TextEditingControllers for email and password fields
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    // Dispose of the controllers when the widget is disposed
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Two semi-circles on top of the page
          Positioned(
            top: -150, // Adjust this value to control the position
            left: -50,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                color: Color.fromRGBO(0, 128, 255, 0.4), // Transparent blue
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: -50, // Adjust this value to control the position
            left: -160,
            child: Container(
              width: 250,
              height: 250,
              decoration: BoxDecoration(
                color: Color.fromRGBO(0, 128, 255, 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Main content with login form
          Center(
            child: SingleChildScrollView(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 60.0),
                  Text(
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

                  // CustomTextField for Email with controller
                  CustomTextField(
                    controller: emailController, // Passing the email controller
                    hintText: 'Email',
                    icon: Icons.email_outlined,
                  ),
                  const SizedBox(height: 20.0),

                  // CustomTextField for Password with controller
                  CustomTextField(
                    controller:
                        passwordController, // Passing the password controller
                    hintText: 'Kata Sandi',
                    icon: Icons.lock_outline,
                    isPassword: true,
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(
                            context, AppRoutes.forgotPassword);
                      },
                      child: Text(
                        'Lupa Kata Sandi?',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 30.0),

                  PrimaryButton(
                    onPress: () {
                      // Access email and password values
                      String email = emailController.text;
                      String password = passwordController.text;

                      // For now, navigate to main route
                      Navigator.pushReplacementNamed(context, AppRoutes.main);

                      // Perform the login operation with email and password
                      // Example: authenticateUser(email, password);
                    },
                    text: 'Masuk',
                  ),
                  const SizedBox(height: 25.0),
                  Align(
                    alignment: Alignment.center,
                    child: AccountCheck(
                      isLogin: true,
                      onPress: () {
                        Navigator.pushReplacementNamed(
                            context, AppRoutes.register);
                      },
                    ),
                  ),
                  const SizedBox(height: 20.0),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
