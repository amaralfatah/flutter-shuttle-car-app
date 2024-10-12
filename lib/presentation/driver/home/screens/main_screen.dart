import 'dart:async';

import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/presentation/driver/home/blocs/main_bloc.dart';
// ignore: unused_import
import 'package:shuttle_car/presentation/driver/history/screens/history_screen.dart';
import 'package:shuttle_car/presentation/driver/home/screens/home_screen.dart';
import 'package:shuttle_car/presentation/driver/map/screens/map_screen.dart';
import 'package:shuttle_car/presentation/driver/profiles/screens/profile_screen.dart';

import '../../../../data/datastores/auth_local_datastore.dart';
import '../../../../routes/app_routes.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late Timer _logoutTimer;

  @override
  void initState() {
    super.initState();
    // _startAutoLogoutTimer();
  }

  // Fungsi untuk memulai timer pengecekan logout otomatis
  void _startAutoLogoutTimer() {
    _logoutTimer =
        Timer.periodic(const Duration(minutes: 5), (Timer timer) async {
      bool shouldLogout = await AuthLocalDatastore().hasTimePassed();
      if (shouldLogout) {
        _performLogout();
        timer.cancel(); // Hentikan timer setelah logout
      }
    });
  }

  // Fungsi untuk melakukan logout
  void _performLogout() async {
    await AuthLocalDatastore().removeAuthData();
    if (mounted) {
      Navigator.pushReplacementNamed(context, AppRoutes.login);
    }
  }

  @override
  void dispose() {
    _logoutTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> bodyItems = [
      const HomeScreen(),
      const HistoryScreen(),
      // const MapScreen(),
      const ProfileScreen(),
    ];

    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        return Scaffold(
          extendBody: true,
          body: Stack(
            children: [
              bodyItems[state.tabIndex],
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: CurvedNavigationBar(
                  items: [
                    Icon(
                      Icons.home,
                      color: state.tabIndex == 0
                          ? AppColors.primary
                          : AppColors.secondary,
                    ),
                    Icon(
                      Icons.history,
                      color: state.tabIndex == 1
                          ? AppColors.primary
                          : AppColors.secondary,
                    ),
                    Icon(
                      Icons.person,
                      color: state.tabIndex == 2
                          ? AppColors.primary
                          : AppColors.secondary,
                    ),
                  ],
                  animationDuration: const Duration(milliseconds: 300),
                  index: state.tabIndex,
                  color: Colors.white,
                  buttonBackgroundColor: Colors.white,
                  backgroundColor: Colors.transparent,
                  onTap: (index) {
                    BlocProvider.of<MainBloc>(context)
                        .add(ChangeTabEvent(index));
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
