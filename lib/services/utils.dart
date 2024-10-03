import 'package:shared_preferences/shared_preferences.dart';

// set token
void prefSetToken(String token) async {
  //shared prefens
  final prefs = await SharedPreferences.getInstance();
  prefs.setString('Token', token);

  prefs.setInt('LoginTime', DateTime.now().millisecondsSinceEpoch);
}
