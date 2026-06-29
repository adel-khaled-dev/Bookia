import 'dart:developer';
import 'package:bookia/core/local/token_shared.dart';
import 'package:bookia/core/service/Apis/api.dart';
import 'package:bookia/core/service/mathod/api_provider.dart';
import 'package:bookia/features/profile/data/model/profile_respons/profile_respons.dart';

class ProfileRepo {
  static Future<ProfileRespons?> getProfile() async {
    try {
      var respons = await ApiProvider.get(
        endpoint: Api.profile,
        header: {"Authorization": "Bearer ${TokenShared.getToken()}"},
      );
      if (respons.statusCode == 200) {
        var data = ProfileRespons.fromJson(respons.data);
        TokenShared.setUser(data.data);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
      return null;
    }
  }
}
