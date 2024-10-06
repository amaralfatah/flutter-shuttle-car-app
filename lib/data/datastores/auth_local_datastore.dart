import 'package:shared_preferences/shared_preferences.dart';
import 'package:shuttle_car/data/models/responses/login_response_model.dart';

class AuthLocalDatastore {
  Future<void> saveAuthData(LogInResponseModel authResponseModel) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('auth_data', authResponseModel.toJson());
    await pref.setInt('LoginTime', DateTime.now().millisecondsSinceEpoch);
  }

  Future<void> removeAuthData() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('auth_data');
  }

  Future<LogInResponseModel> getAuthData() async {
    final pref = await SharedPreferences.getInstance();
    final authData = pref.getString('auth_data');
    if (authData == null) {
      throw Exception("No authentication data found");
    }
    return LogInResponseModel.fromJson(authData);
  }
}
