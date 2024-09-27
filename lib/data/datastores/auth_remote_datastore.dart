import 'dart:convert'; // Add this import if it's not already there
import 'package:http/http.dart' as http;
import 'package:dartz/dartz.dart';
import '../../core/constants/variables.dart';
import '../models/requests/register_request_model.dart';
import '../models/responses/register_response_model.dart';

class AuthRemoteDatastore {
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
}
