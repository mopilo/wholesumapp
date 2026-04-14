import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  SessionManager._internal();

  SharedPreferences? sharedPreferences;

  static final SessionManager _instance = SessionManager._internal();

  factory SessionManager() => _instance;

  static SessionManager get instance => _instance;

  Future<void> initializeSession() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static const String checkOnboardingKey = 'onboarding';
  static const String usersTokenKey = 'usersTokenKey';

  set isOnboardingSeen(bool code) =>
      sharedPreferences?.setBool(checkOnboardingKey, code);

  bool get isOnboardingSeen =>
      sharedPreferences?.getBool(checkOnboardingKey) ?? false;

  set accessToken(String value) =>
      sharedPreferences?.setString(usersTokenKey, value);

  String get accessToken =>
      sharedPreferences?.getString(usersTokenKey) ?? '';

  Future<bool> logOut() async {
    if (sharedPreferences != null) await sharedPreferences?.clear();
    return true;
  }
}
