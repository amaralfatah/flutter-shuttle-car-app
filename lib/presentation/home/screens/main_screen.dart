import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/constants/colors.dart';
import 'package:shuttle_car/presentation/home/blocs/main_bloc.dart';
import 'package:shuttle_car/presentation/history/screens/history_screen.dart';
import 'package:shuttle_car/presentation/home/screens/home_screen.dart';
import 'package:shuttle_car/presentation/profiles/screens/profile_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> bodyItems = [
      const HomeScreen(),
      const HistoryScreen(),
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
