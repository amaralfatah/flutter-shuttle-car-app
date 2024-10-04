import 'package:flutter/material.dart';
import 'package:shuttle_car/presentation/auth/bloc/login/login_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/logout/logout_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/profile/profile_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/register/register_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/trips/trips_bloc.dart';
import 'package:shuttle_car/presentation/home/blocs/main_bloc.dart';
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
        initialRoute: AppRoutes.splash, // Mulai dengan SplashScreen
        routes: AppRoutes.routes,
      ),
    );
  }
}
