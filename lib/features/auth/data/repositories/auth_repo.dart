import 'dart:developer';
import 'package:bookia/core/service/Apis/api.dart';
import 'package:bookia/core/service/mathod/api_provider.dart';
import 'package:bookia/features/auth/data/models/auth_data.dart';
import 'package:bookia/core/service/Apis/prams.dart';
import 'package:bookia/core/local/token_shared.dart';

class AuthRepo {
  //
  static Future<AuthData?> login(PramsApi prams) async {
    try {
      var response = await ApiProvider.post(
        endpoint: Api.login,
        data: prams.toJson(),
      );
      if (response.statusCode == 200) {
        var data = AuthData.fromJson(response.data);
        return tokenAnduser(data);
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static Future<AuthData?> register(PramsApi prams) async {
    try {
      var response = await ApiProvider.post(
        endpoint: Api.register,
        data: prams.toJson(),
      );
      if (response.statusCode == 201) {
        var data = AuthData.fromJson(response.data);
        return tokenAnduser(data);
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }

  static AuthData tokenAnduser(AuthData data) {
    TokenShared.setToken(data.data?.token);
    TokenShared.setUser(data.data?.user);
    return data;
  }
}
