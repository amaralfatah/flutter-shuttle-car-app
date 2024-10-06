import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDatastore {
  // Future<void> saveAuthData(LogInResponseModel authResponseModel) async {
  //   final pref = await SharedPreferences.getInstance();
  //   await pref.setString('auth_data', authResponseModel.toJson());
  //   await pref.setInt('LoginTime', DateTime.now().millisecondsSinceEpoch);
  // }

  Future<void> setToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('Token', token);
    await pref.setInt('LoginTime', DateTime.now().millisecondsSinceEpoch);
  }

  Future<void> removeAuthData() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('auth_data');
  }

  Future<String> getToken() async {
    final pref = await SharedPreferences.getInstance();
    final token = pref.getString('Token');
    if (token == null) {
      throw Exception("No authentication data found");
    }
    return token;
  }
}
