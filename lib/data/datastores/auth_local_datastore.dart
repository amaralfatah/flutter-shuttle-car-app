import 'package:shared_preferences/shared_preferences.dart';

class AuthLocalDatastore {
  Future<void> setToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setString('Token', token);
    await pref.setInt('LoginTime',
        DateTime.now().millisecondsSinceEpoch); // Simpan waktu login
  }

  Future<void> removeAuthData() async {
    final pref = await SharedPreferences.getInstance();
    await pref.remove('Token');
    await pref.remove('LoginTime'); // Hapus waktu login saat logout
  }

  Future<String> getToken() async {
    final pref = await SharedPreferences.getInstance();
    final token = pref.getString('Token');
    if (token == null) {
      throw Exception("No authentication data found");
    }
    return token;
  }

  Future<bool> hasTimePassed() async {
    final pref = await SharedPreferences.getInstance();
    int? loginTime = pref.getInt('LoginTime');
    if (loginTime != null) {
      DateTime loginDateTime = DateTime.fromMillisecondsSinceEpoch(loginTime);
      DateTime now = DateTime.now();
      return now.difference(loginDateTime).inMinutes >=
          59; // 59 menit
    }
    return false;
  }

}
