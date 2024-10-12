import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/auth/bloc/login/login_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/logout/logout_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/profile/profile_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/register/register_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/trips/trips_bloc.dart';
import 'package:shuttle_car/presentation/auth/screens/login_screen.dart';
import 'package:shuttle_car/presentation/driver/home/blocs/main_bloc.dart';
import 'package:shuttle_car/presentation/driver/map/bloc/vehicles/vehicles_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'routes/app_routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => MainBloc(),
        ),
        BlocProvider(
          create: (context) => RegisterBloc(),
        ),
        BlocProvider(
          create: (context) => LogInBloc(),
        ),
        BlocProvider(
          create: (context) => ProfileBloc(),
        ),
        BlocProvider(
          create: (context) => TripsBloc(),
        ),
        BlocProvider(
          create: (context) => VehiclesBloc(),
        ),
        BlocProvider(
          create: (context) => LogoutBloc(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Shuttle Car',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          fontFamily: 'Poppins',
          useMaterial3: true,
        ),
        routes: AppRoutes.routes,
        home: const LoginScreen(),
        // home: const MapScreen(),
        // home: FutureBuilder<bool>(
        //   future: OnboardingLocalDatastore().hasSeenOnboarding(),
        //   builder: (context, snapshot) {
        //     if (snapshot.connectionState == ConnectionState.waiting) {
        //       return const SplashScreen(); // Sementara menunggu, tampilkan splash screen
        //     }

        //     if (snapshot.hasData && snapshot.data == false) {
        //       // Jika onboarding belum pernah ditampilkan, tampilkan splash screen
        //       return const SplashScreen();
        //     }

        //     // Cek token untuk login atau main screen
        //     return FutureBuilder<String>(
        //       future: AuthLocalDatastore().getToken(),
        //       builder: (context, authSnapshot) {
        //         if (authSnapshot.connectionState == ConnectionState.waiting) {
        //           return const SplashScreen();
        //         }

        //         if (authSnapshot.hasData && authSnapshot.data != null) {
        //           return const MainScreen();
        //         }

        //         if (authSnapshot.hasError) {
        //           // return const LoginScreen();
        //           return const MapScreen();
        //         }

        //         return const SplashScreen();
        //       },
        //     );
        //   },
        // ),
      ),
    );
  }
}
