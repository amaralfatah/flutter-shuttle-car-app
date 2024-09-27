
import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDatastore {
  // Future<void> saveAuthData(AuthResponseModel authResponseModel) async {
  //   final pref = await SharedPreferences.getInstance();
  //   await pref.setString('auth_data', authResponseModel.toJson());
  // }

  Future<void> removeAuthData() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('auth_data');
  }

  // Future<AuthResponseModel> getAuthData() async {
  //   final pref = await SharedPreferences.getInstance();
  //   final authData = pref.getString('auth_data');
  //   if (authData == null) {
  //     throw Exception("No authentication data found");
  //   }
  //   return AuthResponseModel.fromJson(authData);
  // }
}
