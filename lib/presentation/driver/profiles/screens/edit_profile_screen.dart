import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart'; // Import image picker
import 'package:permission_handler/permission_handler.dart'; // Import permission handler
import 'package:shuttle_car/presentation/auth/bloc/profile/profile_bloc.dart';
import '../../../../core/constants/variables.dart';
import '../../../user/profiles/widgets/header_style01.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({Key? key}) : super(key: key);

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  String? _imagePath; // To store the image path

  Future<void> _pickImage() async {
    // Check and request storage and camera permissions
    final storageStatus = await Permission.storage.request();
    final cameraStatus = await Permission.camera.request();

    if (storageStatus.isGranted && cameraStatus.isGranted) {
      try {
        final ImagePicker picker = ImagePicker(); // Initialize the ImagePicker
        final XFile? pickedFile = await picker.pickImage(
            source: ImageSource.gallery); // Open the gallery

        if (pickedFile != null) {
          setState(() {
            _imagePath = pickedFile.path; // Update the image path
          });
        } else {
          print("No image selected.");
        }
      } catch (e) {
        print("Error picking image: $e"); // Print any errors
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to pick image: $e")),
        );
      }
    } else {
      // Handle permission denied
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text("Permission denied to access gallery or camera")),
      );
    }
  }

  @override
  void initState() {
    context.read<ProfileBloc>().add(const ProfileEvent.fetchProfile());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100], // Background color
      body: SingleChildScrollView(
        child: Stack(
          children: [
            const HeaderStyle01(),
            BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                return state.when(
                  initial: () => const Center(child: Text('No Profile')),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  success: (state) {
                    return Column(
                      children: [
                        SafeArea(
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.arrow_back,
                                      color: Colors.white),
                                  onPressed: () {
                                    Navigator.pop(context);
                                  },
                                ),
                                const Spacer(),
                                const Text(
                                  'Profil',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(flex: 2),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 50),
                        Center(
                          child: Stack(
                            alignment: Alignment.bottomRight,
                            children: [
                                CircleAvatar(
                                radius: 65,
                                backgroundColor: Colors.white,
                                backgroundImage: _imagePath != null
                                  ? FileImage(File(_imagePath!))
                                  : state.photo != null
                                    ? NetworkImage(
                                      '${Variables.baseUrl}${state.photo}')
                                    : const AssetImage(
                                        'assets/images/profile.jpeg')
                                      as ImageProvider,
                                ),
                              Positioned(
                                bottom: 0,
                                right: 0,
                                child: CircleAvatar(
                                  backgroundColor: Colors.blueAccent,
                                  radius: 18,
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.camera_alt,
                                      size: 18,
                                      color: Colors.white,
                                    ),
                                    onPressed:
                                        _pickImage, // Trigger image picking
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Nama',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.blueAccent,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller:
                                    TextEditingController(text: state.name),
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 14, horizontal: 16),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                        color: Colors.transparent),
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Nomor Telpon',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                  color: Colors.blueAccent,
                                ),
                              ),
                              const SizedBox(height: 8),
                              TextField(
                                controller:
                                    TextEditingController(text: state.phone),
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.symmetric(
                                      vertical: 14, horizontal: 16),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                        color: Colors.transparent),
                                  ),
                                  filled: true,
                                  fillColor: Colors.white,
                                ),
                              ),
                              const SizedBox(height: 30),
                              ElevatedButton(
                                onPressed: () {
                                  // Save action
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blueAccent,
                                  minimumSize: const Size(double.infinity, 50),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 2,
                                ),
                                child: const Text(
                                  'Simpan',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                  error: (message) => Center(child: Text(message)),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  runApp(const MaterialApp(
    home: EditProfileScreen(),
    debugShowCheckedModeBanner: false, // Hide debug banner
  ));
}
