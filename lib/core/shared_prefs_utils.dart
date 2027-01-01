import 'package:shared_preferences/shared_preferences.dart';

/// Key
class SharedPrefsKeys {
  static const String key = 'onBoarding';
}

/// Save data
Future<void> saveOnBoardingState() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  await prefs.setBool(SharedPrefsKeys.key, false);
}

/// Get data
Future<bool> getOnBoarding() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  return prefs.getBool(SharedPrefsKeys.key) ?? true;
}
