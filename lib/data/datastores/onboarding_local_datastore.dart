import 'package:shared_preferences/shared_preferences.dart';

class OnboardingLocalDatastore {
  static const String _onboardingKey = 'hasSeenOnboarding';

  // Menyimpan status bahwa onboarding sudah ditampilkan
  Future<void> setOnboardingSeen() async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool(_onboardingKey, true);
  }

  // Mengecek apakah onboarding sudah ditampilkan sebelumnya
  Future<bool> hasSeenOnboarding() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool(_onboardingKey) ?? false;
  }
}
