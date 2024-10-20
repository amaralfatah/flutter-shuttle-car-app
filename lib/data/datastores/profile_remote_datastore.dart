// profile_remote_datastore.dart
import 'dart:io';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shuttle_car/core/constants/variables.dart';
import '../models/requests/update_profile_request_model.dart';

class ProfileRemoteDataStore {
  Future<http.StreamedResponse> sendRequest(UpdateProfileRequestModel model) async {
    final pref = await SharedPreferences.getInstance();
    final String? token = pref.getString('Token');

    if (token == null) {
      throw Exception('Token not found, please log in again.');
    }

    var request = http.MultipartRequest('POST', Uri.parse('${Variables.baseUrl}/users/updateProfile'));

    // Set headers for JWT token authentication
    request.headers['Authorization'] = 'Bearer $token';

    // Attach form-data
    request.fields['name'] = model.name;

    if (model.photo != null) {
      var photoStream = http.ByteStream(model.photo!.openRead());
      var photoLength = await model.photo!.length();
      var multipartFile = http.MultipartFile(
        'photo',
        photoStream,
        photoLength,
        filename: model.photo!.path.split('/').last,
      );
      request.files.add(multipartFile);
    }

    // Send the request
    return await request.send();
  }

  static Future<String> getResponse(http.StreamedResponse response) async {
    final responseData = await response.stream.bytesToString();
    if (response.statusCode == 200) {
      return 'Profile updated successfully: $responseData';
    } else {
      return 'Failed to update profile: $responseData';
    }
  }
}
