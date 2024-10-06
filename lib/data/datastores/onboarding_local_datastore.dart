import 'package:shared_preferences/shared_preferences.dart';

class OnboardingLocalDatastore {

  Future<void> saveOnboardingStatus(bool isOnboardingCompleted) async {
    // Save onboarding status to local storage
    final pref = await SharedPreferences.getInstance();
    await pref.setBool('isOnboardingCompleted', isOnboardingCompleted);
  }

  Future<bool> getOnboardingStatus() async {
    // Get onboarding status from local storage
    final pref = await SharedPreferences.getInstance();
    final isOnboardingCompleted = pref.getBool('isOnboardingCompleted');
    if (isOnboardingCompleted == null) {
      throw Exception("No onboarding status found");
    }
    return isOnboardingCompleted;
  }
}