import 'package:shared_preferences/shared_preferences.dart';

const String LOGIN_STATUS = "login_status";

class UserInfo {
  Future<void> setLogin(bool value) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();

    await pref.setBool(LOGIN_STATUS, value);
  }

  Future<bool> getLogin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();

    return pref.getBool(LOGIN_STATUS) ?? false;
  }

  Future<void> logout() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();

    await pref.clear();
  }
}
