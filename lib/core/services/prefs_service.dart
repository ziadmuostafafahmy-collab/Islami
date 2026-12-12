import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  PrefsService._();

  static const String _onboardingKey = 'onboarding_seen';
  static const String _recentSurasKey = 'recent_suras';
  static const int _maxRecent = 5;


  static Future<bool> isOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }

  static Future<void> setOnboardingSeen() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }


  static Future<List<int>> getRecentSuras() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_recentSurasKey) ?? [];
    return list.map(int.parse).toList();
  }

  static Future<void> addRecentSura(int number) async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList(_recentSurasKey) ?? [];
    list.remove(number.toString());
    list.insert(0, number.toString());
    if (list.length > _maxRecent) list.removeRange(_maxRecent, list.length);
    await prefs.setStringList(_recentSurasKey, list);
  }
}
