import 'dart:developer';

import 'package:bookia/core/service/Apis/api.dart';
import 'package:bookia/core/service/Apis/prams.dart';
import 'package:bookia/core/service/mathod/api_provider.dart';
import 'package:bookia/features/Otp/data/model/chackotprespons/chackotprespons.dart';

class OtpRepo {
  static Future<Chackotprespons?> otpCheck(PramsApi prams) async {
    try {
      var respons = await ApiProvider.post(
        endpoint: Api.checkforgetpassword,
        data: prams.toJson(),
      );
      if (respons.statusCode == 200) {
        var data = Chackotprespons.fromJson(respons.data);
        return data;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }
}
