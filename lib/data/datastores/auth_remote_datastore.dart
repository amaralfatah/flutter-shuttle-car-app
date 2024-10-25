import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shuttle_car/data/models/requests/chek_email_reqeust_model.dart';
import 'package:shuttle_car/data/models/requests/login_request_model.dart';
import 'package:shuttle_car/data/models/responses/chek_response_email_model.dart';
import 'package:shuttle_car/data/models/responses/login_response_model.dart';
import 'package:shuttle_car/data/models/responses/logout_response_model.dart';
import 'package:shuttle_car/data/models/responses/profile_reponse_model.dart';
import 'package:shuttle_car/data/models/responses/trips_response_by_uuid.dart';
import 'package:shuttle_car/data/models/responses/vehicle_rider_by_uuid_response_model.dart';
import '../../core/constants/variables.dart';
import '../models/requests/change_password_request_model.dart';
import '../models/requests/register_request_model.dart';
import '../models/requests/update_vehicles_rider_request_model.dart';
import '../models/responses/change_password_response_model.dart';
import '../models/responses/register_response_model.dart';
import '../models/responses/trips_response_model.dart';
import '../models/responses/vehicles_rider_response_model.dart';
import 'package:logger/logger.dart';

class AuthRemoteDatastore {
  final logger = Logger();

  // AuthRemoteDatastore() {
  //   // _initialize();
  // }
  //
  // // Method untuk memuat baseUrl
  // Future<void> _initialize() async {
  //   await Variables.loadBaseUrl();
  // }

  // chek email
  Future<Either<String, ChekEmailResponseModel>> chekEmailDataStore(
      ChekEmailRequestModel chekEmailRequestModel) async {
    try {
      final response = await http.post(
        Uri.parse('${Variables.baseUrl}/chekEmail'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(chekEmailRequestModel.toJson()),
      );

      print('Request Payload: ${chekEmailRequestModel.toJson()}');

      if (response.statusCode == 200) {
        return Right(
            ChekEmailResponseModel.fromJson(jsonDecode(response.body)));
      } else {
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');

        final responseData = jsonDecode(response.body);
        String errorMessage = responseData['message'] ?? 'chek email gagal';

        return Left('Message: $errorMessage');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }

  // change password
  Future<Either<String, ChangePasswordResponseModel>> changePasswordDataStore(
      ChangePasswordRequestModel chekEmailRequestModel) async {
    try {
      final response = await http.put(
        Uri.parse('${Variables.baseUrl}/changePassword'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: jsonEncode(chekEmailRequestModel.toJson()),
      );

      print('Request Payload: ${chekEmailRequestModel.toJson()}');

      if (response.statusCode == 200) {
        return Right(
            ChangePasswordResponseModel.fromJson(jsonDecode(response.body)));
      } else {
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');

        final responseData = jsonDecode(response.body);
        String errorMessage = responseData['message'] ?? '';

        return Left('Message: $errorMessage');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }

  // register
  Future<Either<String, RegisterResponseModel>> register(
      RegisterRequestModel registerRequestModel) async {
    try {
      final response = await http.post(
        Uri.parse('${Variables.baseUrl}/register'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body:
            registerRequestModel.toJson(), // Ensure this is formatted correctly
      );

      // Print the request payload for debugging
      print('Request Payload: ${registerRequestModel.toJson()}');

      if (response.statusCode == 200) {
        return Right(RegisterResponseModel.fromJson(response.body));
      } else {
        // Log the server response
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');
        return Left(
            'Failed to register: ${response.reasonPhrase}'); // More descriptive error
      }
    } catch (e) {
      return Left('An error occurred: $e'); // Handle exceptions
    }
  }

  // login
  Future<Either<String, LogInResponseModel>> loginDataStore(
      LogInRequestModel logInRequestModel) async {
    try {
      final response = await http.post(
        Uri.parse('${Variables.baseUrl}/login'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: logInRequestModel.toJson(),
      );

      print('Request Payload: ${logInRequestModel.toJson()}');

      if (response.statusCode == 200) {
        return Right(LogInResponseModel.fromJson(response.body));
      } else {
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');

        final responseData = jsonDecode(response.body);
        String errorMessage = responseData['message'] ?? 'Login gagal';

        // Mengembalikan error dalam format yang lebih informatif
        return Left('Message: $errorMessage');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }

  // getProfile
  Future<Either<String, ProfileResponseModel>> profileDataStore() async {
    try {
      // get token from shared preferences
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('Token');

      if (token == null) {
        return const Left('Token not found, please log in again.');
      }

      final response = await http.get(
        Uri.parse('${Variables.baseUrl}/users/profile'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $token',
        },
      );

      print('Request URL: ${Variables.baseUrl}/users/profile');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');
        return Right(ProfileResponseModel.fromJson(jsonResponse));
      } else {
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');

        final responseData = jsonDecode(response.body);
        String errorMessage =
            responseData['message'] ?? 'Failed to retrieve profile data';

        return Left('Message: $errorMessage');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }

  // get trips
  Future<Either<String, TripsResponseModel>> getTripsDataStore() async {
    try {
      // get token from shared preferences
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('Token');

      if (token == null) {
        return const Left('Token not found, please log in again.');
      }

      final response = await http.get(
        Uri.parse('${Variables.baseUrl}/trips'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

        logger.i('Request URL: ${Variables.baseUrl}/trips');
        logger.i('Response Status: ${response.statusCode}');
        logger.i('Response Body: ${response.body}');
        return Right(TripsResponseModel.fromJson(jsonResponse));
      } else {
        // logger.i('Request URL: ${Variables.baseUrl}/trips');
        logger.i('Response Status: ${response.statusCode}');
        logger.i('Response Body: ${response.body}');

        final responseData = jsonDecode(response.body);
        String errorMessage =
            responseData['message'] ?? 'Failed to retrieve trips data';

        return Left('Message: $errorMessage');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }

  // get trips by uuid
  Future<Either<String, TripsByUuidResponseModel>> getTripsByUuIdDataStore(
      String uuId) async {
    try {
      // get token from shared preferences
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('Token');

      if (token == null) {
        return const Left('Token not found, please log in again.');
      }

      final response = await http.get(
        Uri.parse('${Variables.baseUrl}/tripsByUuid/$uuId'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $token',
        },
      );

      print('Request URL: ${Variables.baseUrl}/tripsByUuid/$uuId');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');
        return Right(TripsByUuidResponseModel.fromJson(jsonResponse));
      } else {
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');

        final responseData = jsonDecode(response.body);
        String errorMessage =
            responseData['message'] ?? 'Failed to retrieve tripsByUuId data';

        return Left('Message: $errorMessage');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }

  // get vehicle by uuid user
  Future<Either<String, VehicleRiderByUuidResponseModel>>
      getVehicleRiderByUuIdDataStore() async {
    try {
      // get token from shared preferences
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('Token');

      if (token == null) {
        return const Left('Token not found, please log in again.');
      }

      final response = await http.get(
        Uri.parse('${Variables.baseUrl}/vehiclesRiderByUuidUser'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $token',
        },
      );

      print('Request URL: ${Variables.baseUrl}/vehiclesRiderByUuidUser');

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');
        return Right(VehicleRiderByUuidResponseModel.fromJson(jsonResponse));
      } else {
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');

        final responseData = jsonDecode(response.body);
        String errorMessage = responseData['message'] ??
            'Failed to retrieve vehiclesRiderByUuidUser data';

        return Left('Message: $errorMessage');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }

  // Update Vehicles
  Future<Either<String, VehiclesRiderResponseModel>>
      updateVehicleRiderDataStore(
          UpdateVehiclesRiderRequestModel updateVehiclesRiderRequestModel,
          String vehicleRiderUuId) async {
    try {
      // get token from shared preferences
      final prefs = await SharedPreferences.getInstance();
      final String? token = prefs.getString('Token');

      if (token == null) {
        return const Left('Token not found, please log in again.');
      }

      final response = await http.put(
        Uri.parse(
            '${Variables.baseUrl}/vehiclesRider/update/$vehicleRiderUuId'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(
            updateVehiclesRiderRequestModel.toJson()), // Convert to JSON
      );

      // Print the request payload for debugging
      print(
          'Request Payload: ${jsonEncode(updateVehiclesRiderRequestModel.toJson())}');

      if (response.statusCode == 200) {
        // Parse the response body to the correct model
        return Right(
            VehiclesRiderResponseModel.fromJson(jsonDecode(response.body)));
      } else {
        // Log the server response
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');
        return Left('Failed to update vehicle: ${response.reasonPhrase}');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }

  // logout
  Future<Either<String, LogoutResponseModel>> logOutDataStore(
      String token) async {
    try {
      final response = await http.post(
        Uri.parse('${Variables.baseUrl}/users/logout'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        return Right(LogoutResponseModel.fromJson(jsonResponse));
      } else {
        print('Response Status: ${response.statusCode}');
        print('Response Body: ${response.body}');

        final responseData = jsonDecode(response.body);
        String errorMessage = responseData['message'] ?? 'logOut gagal';

        // Mengembalikan error dalam format yang lebih informatif
        return Left('Message: $errorMessage');
      }
    } catch (e) {
      return Left('An error occurred: $e');
    }
  }
}
