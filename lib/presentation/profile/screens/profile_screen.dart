import 'package:flutter/material.dart';
import 'package:shuttle_car/core/components/custom_menu_item.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/presentation/profile/widgets/header_style01.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final double topWidgetHeight = 200.0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                const HeaderStyle01(),
                Column(
                  children: [
                    const SizedBox(
                      height: 80,
                    ),
                    Positioned(
                      left: (MediaQuery.of(context).size.width / 2) - 100,
                      top: 150,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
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
                                  Column(
                                    children: [
                                      const Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          CircleAvatar(
                                            radius: 31.5,
                                            backgroundImage: AssetImage(
                                                'assets/images/profile.jpeg'),
                                          ),
                                          SizedBox(
                                            height: 0,
                                            width: 17,
                                          ),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Mahbubi Al Fatah',
                                                style: TextStyle(
                                                    fontSize: 17.0,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              SizedBox(
                                                height: 2,
                                              ),
                                              Text(
                                                '082656585688',
                                                style: TextStyle(
                                                    fontSize: 16.0,
                                                    fontWeight:
                                                        FontWeight.normal),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 18,
                                      ),
                                      Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: AppColors.secondary,
                                            width: 1,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        child: const Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 12,
                                          ),
                                          child: const Center(
                                              child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Icon(
                                                Icons.person_2,
                                                color: AppColors.secondary,
                                              ),
                                              SizedBox(
                                                width: 5,
                                              ),
                                              Text(
                                                'Lihat Profile',
                                                style: TextStyle(
                                                    color: AppColors.secondary),
                                              ),
                                            ],
                                          )),
                                        ),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),

                    // change password
                    CustomMenuItem(
                        onPress: () {},
                        text: 'Ganti Kata Sandi',
                        icon: Icons.password),

                    // info
                    CustomMenuItem(
                        onPress: () {},
                        text: 'Ganti Kata Sandi',
                        icon: Icons.info),

                    // logout
                    CustomMenuItem(
                      onPress: () {},
                      text: 'Keluar',
                      icon: Icons.logout,
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
