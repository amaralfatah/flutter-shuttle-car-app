import 'package:shared_preferences/shared_preferences.dart';

class OnboardingLocalDatastore {
  Future<void> saveOnboadingPassed() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool('is_first_time', true);
  }

  Future<bool> getIsFirstTime() async {
    final pref = await SharedPreferences.getInstance();
    final isFirstTime = pref.getBool('is_first_time');
await pref.setBool('is_first_time', false);
    return isFirstTime ?? false;
  }
}
