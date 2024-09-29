import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import 'package:shuttle_car/data/models/requests/login_request_model.dart';
import 'package:shuttle_car/data/models/responses/login_response_model.dart';
import '../../core/constants/variables.dart';
import '../models/requests/register_request_model.dart';
import '../models/responses/register_response_model.dart';

class AuthRemoteDatastore {
  // register
  Future<Either<String, RegisterResponseModel>> register(
      RegisterRequestModel registerRequestModel) async {
    try {
      final response = await http.post(
        Uri.parse('${Variables.baseUrl}/api/register'),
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
        Uri.parse('${Variables.baseUrl}/api/login'),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
        },
        body: logInRequestModel.toJson(), // Ensure this is formatted correctly
      );

      print('Request Payload: ${logInRequestModel.toJson()}');

      if (response.statusCode == 200) {
        print('Response Body: ${jsonDecode(response.body)}');
        final responseData = jsonDecode(response.body);
        String token = responseData['token'];
        String role = responseData['role'];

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
}
