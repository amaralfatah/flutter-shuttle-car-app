import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDatastore {
  Future<void> setOtp(String otp) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('Otp', otp);
  }

  Future<void> setEmail(String email) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('Email', email);
  }

  Future<void> setTokenAndRole(String token, String role) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('Token', token);
    await pref.setString('Role', role);
    await pref.setInt('LoginTime', DateTime.now().millisecondsSinceEpoch);
  }

  Future<void> removeAuthData() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('Token');
    await pref.remove('Role');
    await pref.remove('Email');
    await pref.remove('LoginTime');
  }

  Future<String?> getOtp() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('Otp');
  }

  Future<String?> getEmail() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('Email');
  }

  Future<Map<String, String>?> getTokenAndRoleIfValid() async {
    final pref = await SharedPreferences.getInstance();
    final token = pref.getString('Token');
    final role = pref.getString('Role');
    final loginTime = pref.getInt('LoginTime');

    if (token == null || role == null || loginTime == null) return null;

    final loginDateTime = DateTime.fromMillisecondsSinceEpoch(loginTime);
    final now = DateTime.now();

    if (now.difference(loginDateTime).inMinutes >= 59) {
      await removeAuthData();
      return null;
    }

    return {'token': token, 'role': role};
  }

  Future<bool> hasTimePassed() async {
    final pref = await SharedPreferences.getInstance();
    int? loginTime = pref.getInt('LoginTime');
    if (loginTime != null) {
      DateTime loginDateTime = DateTime.fromMillisecondsSinceEpoch(loginTime);
      DateTime now = DateTime.now();
      return now.difference(loginDateTime).inMinutes >= 1; // 59 menit
    }
    return false;
  }
}
