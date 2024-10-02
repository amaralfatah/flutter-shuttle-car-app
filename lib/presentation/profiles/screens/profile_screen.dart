import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/components/custom_menu_item.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/core/constants/variables.dart';
import 'package:shuttle_car/data/models/responses/profile_reponse_model.dart';
import 'package:shuttle_car/presentation/profiles/profile/profile_bloc.dart';
import 'package:shuttle_car/presentation/profiles/widgets/header_style01.dart';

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
                                            '${Variables.baseUrl}/api${profile.photo}',
                                          )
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
                              Container(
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
                  text: 'Ganti Kata Sandi',
                  icon: Icons.info,
                ),
                CustomMenuItem(
                  onPress: () {},
                  text: 'Keluar',
                  icon: Icons.logout,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
