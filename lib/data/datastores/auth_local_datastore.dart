import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDatastore {
  Future<void> setOtp(String otp) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('Otp', otp); // Simpan role
  }

  Future<void> setTokenAndRole(String token, String role) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('Token', token);
    await pref.setString('Role', role); // Simpan role
    await pref.setInt('LoginTime', DateTime.now().millisecondsSinceEpoch);
  }

  Future<void> removeAuthData() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('Token');
    await pref.remove('Role'); // Hapus role saat logout
    await pref.remove('LoginTime');
  }

  Future<String?> getOtp() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getString('Otp');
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
