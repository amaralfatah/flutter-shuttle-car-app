import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/register/register_bloc.dart';
import 'package:shuttle_car/presentation/auth/widgets/all_ready_account_check.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/routes/app_routes.dart';
import '../../../core/constants/colors.dart';
import '../../../core/components/custom_text_field.dart';
import '../../../data/models/requests/register_request_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  int selectedGender = 1; // Default to male
  final role = 3;
  bool isObscure = true;
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Dispose of the controllers when the screen is no longer in use
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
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
                color: Color.fromRGBO(0, 128, 255, 0.2), // Transparent blue
                shape: BoxShape.circle,
              ),
            ),
          ),

          // Main content with registration form
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                    horizontal: 24.0, vertical: 16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40.0),
                      const Text(
                        'Daftar',
                        style: TextStyle(
                          fontSize: 34.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        'Silakan daftar untuk melanjutkan menggunakan aplikasi kami',
                        style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.grey[600],
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 20.0),

                      // CustomTextField for Name
                      CustomTextField(
                        controller: nameController,
                        hintText: 'Nama',
                        icon: Icons.person_outline,
                      ),

                      // CustomTextField for Email
                      CustomTextField(
                        controller: emailController,
                        hintText: 'Email',
                        icon: Icons.email_outlined,
                      ),

                      // CustomTextField for Password
                      CustomTextField(
                        controller: passwordController,
                        hintText: 'Kata Sandi',
                        icon: Icons.lock_outline,
                        isPassword: true,
                      ),

                      // CustomTextField for Phone
                      CustomTextField(
                        controller: phoneController,
                        hintText: 'Nomor Telepon',
                        icon: Icons.phone,
                      ),

                      const SizedBox(height: 10.0),

                      // Dropdown for Gender Selection
                      DropdownButtonFormField<int>(
                        value: selectedGender,
                        items: const [
                          DropdownMenuItem(value: 1, child: Text("Laki-laki")),
                          DropdownMenuItem(value: 2, child: Text("Perempuan")),
                          DropdownMenuItem(value: 3, child: Text("Lainnya")),
                        ],
                        onChanged: (value) {
                          setState(() {
                            selectedGender = value!;
                          });
                        },
                        decoration: const InputDecoration(
                          labelText: 'Jenis Kelamin',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),
                      const SizedBox(height: 30.0),

                      // Bloc Consumer for Registering
                      BlocConsumer<RegisterBloc, RegisterState>(
                        builder: (context, state) {
                          return state.maybeWhen(
                              loading: () => const Center(
                                  child: CircularProgressIndicator()),
                              error: (message) => Center(
                                  child: Text(message,
                                      style:
                                          const TextStyle(color: Colors.red))),
                              orElse: () {
                                return PrimaryButton(
                                  onPress: () {
                                    if (_formKey.currentState!.validate()) {
                                      final dataRequest = RegisterRequestModel(
                                        officeId:
                                            0, // Assuming you have a valid officeId
                                        name: nameController.text,
                                        email: emailController.text,
                                        password: passwordController.text,
                                        phone: phoneController.text,
                                        gender: selectedGender,
                                        role: role,
                                      );

                                      context.read<RegisterBloc>().add(
                                          RegisterEvent.register(dataRequest));
                                    }
                                  },
                                  text: 'REGISTER',
                                );
                              });
                        },
                        listener: (context, state) {
                          state.maybeWhen(
                            success: (response) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text("Pendaftaran Berhasil"),
                                    backgroundColor: Colors.green),
                              );
                              Future.delayed(const Duration(seconds: 2), () {
                                Navigator.pushReplacementNamed(
                                    context, AppRoutes.login);
                              });
                            },
                            error: (message) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text(message),
                                    backgroundColor: Colors.red),
                              );
                            },
                            orElse: () {},
                          );
                        },
                      ),
                      const SizedBox(height: 25.0),

                      // Account Check Widget
                      Align(
                        alignment: Alignment.center,
                        child: AccountCheck(
                          isLogin: false,
                          onPress: () {
                            Navigator.pushReplacementNamed(
                                context, AppRoutes.login);
                          },
                        ),
                      ),
                      const SizedBox(height: 20.0),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
