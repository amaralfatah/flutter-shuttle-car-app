import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shuttle_car/core/components/custom_menu_item.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/core/constants/variables.dart';
import 'package:shuttle_car/data/models/responses/profile_reponse_model.dart';
import 'package:shuttle_car/presentation/auth/bloc/logout/logout_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/profile/profile_bloc.dart';
import 'package:shuttle_car/presentation/user/profiles/screens/edit_profile_screen.dart';
import 'package:shuttle_car/presentation/user/profiles/widgets/header_style01.dart';
import 'package:shuttle_car/routes/app_routes.dart';

import '../../../auth/screens/login_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Trigger the fetch profile event when the screen is loaded
    context.read<ProfileBloc>().add(const ProfileEvent.fetchProfile());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: Text('No Profile')),
              loading: () => const Center(child: CircularProgressIndicator()),
              success: (profileResponseModel) =>
                  buildProfileUI(profileResponseModel),
              error: (message) => Center(child: Text(message)),
            );
          },
        ),
      ),
    );
  }

  Widget buildProfileUI(ProfileResponseModel profile) {
    return Column(
      children: [
        Stack(
          children: [
            const HeaderStyle01(),
            Column(
              children: [
                const SizedBox(height: 80),
                Positioned(
                  left: (MediaQuery.of(context).size.width / 2) - 100,
                  top: 150,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Card(
                      elevation: 5,
                      shadowColor: Colors.black,
                      color: Colors.white,
                      child: SizedBox(
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  CircleAvatar(
                                    radius: 31.5,
                                    backgroundImage: profile.photo != null
                                        ? NetworkImage(
                                            '${Variables.baseUrl}${profile.photo}')
                                        : const AssetImage(
                                                'assets/images/profile.jpeg')
                                            as ImageProvider,
                                  ),
                                  const SizedBox(width: 17),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        profile.name,
                                        style: const TextStyle(
                                            fontSize: 17.0,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        profile.phone,
                                        style: const TextStyle(
                                            fontSize: 16.0,
                                            fontWeight: FontWeight.normal),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                      context, MaterialPageRoute(builder: (context) => const EditProfileScreen()));
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: AppColors.secondary,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 12),
                                    child: Center(
                                        child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.person_2,
                                          color: AppColors.secondary,
                                        ),
                                        SizedBox(width: 5),
                                        Text(
                                          'Lihat Profile',
                                          style: TextStyle(
                                              color: AppColors.secondary),
                                        ),
                                      ],
                                    )),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                CustomMenuItem(
                  onPress: () {},
                  text: 'Ganti Kata Sandi',
                  icon: Icons.password,
                ),
                CustomMenuItem(
                  onPress: () {},
                  text: 'info apl',
                  icon: Icons.info,
                ),
                BlocConsumer<LogoutBloc, LogOutState>(
                  builder: (context, state) {
                    return state.maybeWhen(
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                      orElse: () {
                        return Column(
                          children: [
                            CustomMenuItem(
                              onPress: () async {
                                // Memicu logout
                                final prefs =
                                    await SharedPreferences.getInstance();
                                final String? token = prefs.getString('Token');
                                // final int? loginTime =
                                //     prefs.getInt('LoginTime');

                                if (token == null) {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        title: const Text("Error"),
                                        content: const Text(
                                            'Token not found, please log in again.'),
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
                                } else {
                                  // Jika token ada, memicu logout

                                  context
                                      .read<LogoutBloc>()
                                      .add(LogOutEvent.logout(token));
                                }
                              },
                              text: 'Keluar',
                              icon: Icons.logout,
                            ),
                          ],
                        );
                      },
                    );
                  },
                  listener: (context, state) {
                    state.maybeWhen(
                      success: (response) {
                        // Menghapus token dari SharedPreferences
                        SharedPreferences.getInstance().then((prefs) {
                          prefs.remove('Token');
                          prefs.remove('Role');
                          prefs.remove('LoginTime');
                        });

                        // Menampilkan dialog sukses
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Berhasil"),
                              content: Text(
                                  response.message), // Pesan sukses dari bloc
                              actions: [
                                TextButton(
                                  onPressed: () {
                                    Navigator.of(context).pop();
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const LoginScreen(),
                                      ),
                                    );
                                  },
                                  child: const Text("Tutup"),
                                ),
                              ],
                            );
                          },
                        );
                        Future.delayed(const Duration(seconds: 2), () {
                          Navigator.pushReplacementNamed(
                              context, AppRoutes.login);
                        });
                      },
                      error: (message) {
                        // Menampilkan dialog error
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return AlertDialog(
                              title: const Text("Error"),
                              content: Text(message), // Pesan error dari bloc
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
                        Future.delayed(const Duration(seconds: 3), () {
                          if (Navigator.of(context).canPop()) {
                            Navigator.of(context).pop();
                          }
                        });
                      },
                      orElse: () {},
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
