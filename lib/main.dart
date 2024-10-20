import 'package:flutter/material.dart';
import 'package:shuttle_car/data/datastores/profile_remote_datastore.dart';
import 'package:shuttle_car/data/models/requests/update_profile_request_model.dart';
import 'package:shuttle_car/presentation/auth/bloc/forgotPassword/changePassword/change_password_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/forgotPassword/chekEmail/chek_email_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/login/login_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/logout/logout_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/profile/profile_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/register/register_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/trips/trips_bloc.dart';
import 'package:shuttle_car/presentation/auth/bloc/tripsByUuid/trips_by_uuid_bloc.dart';
import 'package:shuttle_car/presentation/auth/screens/change_password_screen.dart';
import 'package:shuttle_car/presentation/auth/screens/forgot_password_screen.dart';
import 'package:shuttle_car/presentation/auth/screens/login_screen.dart';
import 'package:shuttle_car/presentation/auth/screens/verifikasi_otp_screen.dart';
import 'package:shuttle_car/presentation/driver/home/blocs/main_bloc.dart';
import 'package:shuttle_car/presentation/driver/map/bloc/vehicleRiderByUuId/vehicle_rider_by_uuid_bloc.dart';
import 'package:shuttle_car/presentation/driver/map/bloc/vehicles/vehicles_rider_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shuttle_car/presentation/driver/profiles/bloc/update_profile/update_profile_bloc_bloc.dart';

import 'data/datastores/auth_local_datastore.dart';
import 'data/models/requests/update_profile_request_model.dart';
import 'presentation/driver/home/screens/main_screen.dart' as driverMain;
import 'presentation/user/home/screens/main_screen.dart' as userMain;
import 'presentation/onboarding/screens/splash_screen.dart';
import 'presentation/user/profiles/bloc/bloc/update_profile_user_bloc.dart';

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
          create: (context) => TripsByUuidBloc(),
        ),
        BlocProvider(
          create: (context) => VehiclesRiderBloc(),
        ),
        BlocProvider(
          create: (context) => VehicleRiderByUuidBloc(),
        ),
        BlocProvider(
          create: (context) => ChekEmailBloc(),
        ),
        BlocProvider(
          create: (context) => ChangePasswordBloc(),
        ),
        BlocProvider(
          create: (context) => LogoutBloc(),
        ),
        BlocProvider(
          create: (context) => UpdateProfileBloc(ProfileRemoteDataStore()),
        ),
        BlocProvider(
          create: (context) => UpdateProfileUserBloc(ProfileRemoteDataStore()),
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
          home: const ChangePasswordScreen()
          //     FutureBuilder<Map<String, String>?>(
          //   future: AuthLocalDatastore().getTokenAndRoleIfValid(),
          //   builder: (context, snapshot) {
          //     if (snapshot.connectionState == ConnectionState.waiting) {
          //       return const SplashScreen();
          //     }
          //     if (snapshot.hasData && snapshot.data != null) {
          //       final role = snapshot.data!['role'];
          //       if (role == 'user') {
          //         return const userMain.MainScreen();
          //       } else if (role == 'driver') {
          //         return const driverMain.MainScreen();
          //       }
          //     }
          //     return const LoginScreen();
          //   },
          // ),
          ),
    );
  }
}
