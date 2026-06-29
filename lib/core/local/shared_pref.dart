import 'package:shared_preferences/shared_preferences.dart';

class SharedPref {
  static late SharedPreferences pref;
  static Future<void> init() async {
    pref = await SharedPreferences.getInstance();
  }

  static Future<void> setListString(String key, List<String> value) async {
    await pref.setStringList(key, value);
  }

  static List<String>? getListString(String key) {
    return pref.getStringList(key);
  }

  static Future<void> setString(String key, String value) async {
    await pref.setString(key, value);
  }

  static String? getString(String key) {
    return pref.getString(key);
  }

  static Future<void> setbool(String key, bool value) async {
    await pref.setBool(key, value);
  }

  static bool getbool(String key) {
    return pref.getBool(key) ?? false;
  }
}
