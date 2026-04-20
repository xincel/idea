import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPrefs {
  OnboardingPrefs._();

  static const _tripTabsIntro = 'onboarding_trip_tabs_intro_v1';

  static Future<bool> tripTabsIntroSeen() async {
    final p = await SharedPreferences.getInstance();
    return p.getBool(_tripTabsIntro) ?? false;
  }

  static Future<void> setTripTabsIntroSeen() async {
    final p = await SharedPreferences.getInstance();
    await p.setBool(_tripTabsIntro, true);
  }
}
