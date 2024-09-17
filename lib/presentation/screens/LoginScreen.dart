import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/screens/HomeScreen.dart';
import 'package:shuttle_car/presentation/screens/RegisterScreen.dart';
import 'package:shuttle_car/presentation/widgets/AllReadyAccountCheck.dart';
import 'package:shuttle_car/presentation/widgets/button/ButtonStyle01.dart';
import 'package:shuttle_car/presentation/widgets/textField/InputTextStyle01.dart';
import 'package:shuttle_car/presentation/widgets/textField/InputTextStyle02.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

bool isObscure = true;

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController passwordControll = TextEditingController();

  @override
  void initState() {
    super.initState();
    passwordControll = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40.0),
                const Text(
                  'Masuk',
                  style: TextStyle(
                    fontSize: 32.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8.0),
                const Text(
                  'Please login to continue using our app',
                  style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 130.0),
                const InputTextStyle1(
                    hintText: 'Email', icons: Icons.email_outlined),
                const SizedBox(height: 20.0),
                InputTextStyle2(
                  hintText: 'Password',
                  validator: (value) => value == null || value.isEmpty
                      ? 'Masukkan Password'
                      : null,
                  iconButton: IconButton(
                    onPressed: () {
                      setState(() {
                        isObscure = !isObscure;
                      });
                    },
                    icon: Icon(
                        isObscure ? Icons.visibility : Icons.visibility_off),
                  ),
                  isObsecure: isObscure,
                  passwordController: passwordControll,
                  icons: Icons.lock_outline,
                ),

                const SizedBox(height: 10.0),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Lupa password?',
                      style: TextStyle(
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ),
                // const SizedBox(height: 10.0),
                ButtonStyle01(
                  onPress: () {
                    // Navigasi ke HomeScreen
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                ),
                // const SizedBox(height: 05.0),
                AllReadyAccountChek(press: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const RegisterScreen(),
                    ),
                    (Route<dynamic> route) =>
                        false, // This removes all previous routes
                  );
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
