import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/core/config/colors.dart';
import 'package:shuttle_car/presentation/blocs/main_bloc.dart';
import 'package:shuttle_car/presentation/screens/history_screen.dart';
import 'package:shuttle_car/presentation/screens/home_screen.dart';
import 'package:shuttle_car/presentation/screens/profile_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Widget> _bodyItems = [
      const HomeScreen(),
      const HistoryScreen(),
      const ProfileScreen(),
    ];

    return BlocBuilder<MainBloc, MainState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: _bodyItems[
              state.tabIndex], // Make sure tabIndex exists in MainState
          bottomNavigationBar: CurvedNavigationBar(
            items: [
              Icon(
                Icons.home,
                color: state.tabIndex == 0
                    ? AppColors.primary // Active color
                    : AppColors.secondary, // Inactive color
              ),
              Icon(
                Icons.history,
                color: state.tabIndex == 1
                    ? AppColors.primary // Active color
                    : AppColors.secondary, // Inactive color
              ),
              Icon(
                Icons.person,
                color: state.tabIndex == 2
                    ? AppColors.primary // Active color
                    : AppColors.secondary, // Inactive color
              ),
            ],
            animationDuration: const Duration(milliseconds: 300),
            index: state.tabIndex,
            color: Colors.white, // Background color of the bar
            buttonBackgroundColor:
                Colors.white, // Color of the button in the middle if used
            backgroundColor:
                AppColors.white, // Background color of the CurvedNavigationBar
            onTap: (index) {
              // Dispatch the event for changing the tab
              BlocProvider.of<MainBloc>(context).add(ChangeTabEvent(index));
            },
          ),
        );
      },
    );
  }
}
