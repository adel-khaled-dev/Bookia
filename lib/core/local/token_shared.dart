import 'dart:convert';

import 'package:bookia/features/auth/data/models/user.dart';
import 'package:bookia/core/local/shared_pref.dart';

class TokenShared {
  static const String kToken = "token";
  static const String kuser = "user";
  //token
  static Future<void> setToken(String? token) async {
    if (token == null) {
      return;
    }
    await SharedPref.setString(kToken, token);
  }

  static String getToken() {
    return SharedPref.getString(kToken) ?? "";
  }

  //user
  static Future<void> setUser(User? user) async {
    if (user == null) {
      return;
    }
    //obj==>json==>string (encoding)
    var json = user.toJson();
    var users = jsonEncode(json);
    await SharedPref.setString(kuser, users);
  }

  static User? getUser() {
    var userInfo = SharedPref.getString(kuser);
    if (userInfo == null) {
      return null;
    }
    //string==>json==>obj (decoding)
    var user = jsonDecode(userInfo);
    return User.fromJson(user);
  }
}
