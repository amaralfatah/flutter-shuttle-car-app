import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shuttle_car/core/components/custom_text_field.dart';
import 'package:shuttle_car/core/components/primary_button.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/core/constants/variables.dart';

class InputBaseUrl extends StatefulWidget {
  const InputBaseUrl({super.key});

  @override
  State<InputBaseUrl> createState() => _InputBaseUrlState();
}

class _InputBaseUrlState extends State<InputBaseUrl> {
  final TextEditingController baseUrlController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // Dispose of the controllers when the screen is no longer in use
    baseUrlController.dispose();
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
              decoration: const BoxDecoration(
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
              decoration: const BoxDecoration(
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
                        'Base Url',
                        style: TextStyle(
                          fontSize: 34.0,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      const SizedBox(height: 8.0),
                      Text(
                        'input base url',
                        style: TextStyle(
                          fontSize: 16.0,
                          color: Colors.grey[600],
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 20.0),

                      // CustomTextField for Name
                      CustomTextField(
                        controller: baseUrlController,
                        hintText: 'base url',
                        icon: Icons.person_outline,
                      ),

                      const SizedBox(height: 30.0),

                      PrimaryButton(
                        onPress: () async {
                          String newBaseUrl = baseUrlController.text;

                          // await Variables.saveBaseUrl(newBaseUrl);
                          // // Setelah disimpan, muat baseUrl terbaru
                          // await Variables.loadBaseUrl();
                          // print("Base URL saved: ${Variables.baseUrl}");

                          // Tampilkan pesan atau lakukan sesuatu setelah penyimpanan berhasil
                          print("base url berhasil disimpan: $newBaseUrl");
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title: const Text('Sukses'),
                                content: Text(
                                    'Base URL berhasil disimpan: $newBaseUrl'),
                                actions: <Widget>[
                                  TextButton(
                                    child: const Text('OK'),
                                    onPressed: () {
                                      Navigator.of(context)
                                          .pop(); // Menutup dialog
                                    },
                                  ),
                                ],
                              );
                            },
                          );
                        },
                        text: 'Base Url',
                      ),

                      const SizedBox(height: 25.0),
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
