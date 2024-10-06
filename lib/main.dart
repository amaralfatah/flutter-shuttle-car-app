import 'package:flutter/material.dart';
import 'package:shuttle_car/data/datastores/auth_local_datastore.dart';
import 'package:shuttle_car/data/datastores/onboarding_local_datastore.dart';
import 'package:shuttle_car/data/models/requests/login_request_model.dart';
import 'package:shuttle_car/presentation/auth/bloc/login/login_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/logout/logout_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/profile/profile_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/register/register_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/trips/trips_bloc.dart';
import 'package:shuttle_car/presentation/auth/screens/login_screen.dart';
import 'package:shuttle_car/presentation/home/blocs/main_bloc.dart';
import 'package:shuttle_car/presentation/home/screens/main_screen.dart';
import 'package:shuttle_car/presentation/onboarding/screens/splash_screen.dart';
import 'routes/app_routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
        // home: const SplashScreen(),
        home: FutureBuilder<String>(
          future: AuthLocalDatastore().getToken(),
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return const MainScreen();
            } else {
              return FutureBuilder<bool>(
                future: OnboardingLocalDatastore().getIsFirstTime(),
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    return snapshot.data!
                        ? const LoginScreen()
                        : const MainScreen();
                  } else {
                    return SplashScreen();
                  }
                },
              );
            }
          },
        ),
      ),
    );
  }
}
