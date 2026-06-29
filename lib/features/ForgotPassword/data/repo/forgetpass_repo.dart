import 'dart:developer';

import 'package:bookia/core/service/Apis/api.dart';
import 'package:bookia/core/service/mathod/api_provider.dart';
import 'package:bookia/features/ForgotPassword/data/model/forget_response/forget_response.dart';
import 'package:bookia/core/service/Apis/prams.dart';

class ForgetpassRepo {
  static Future<ForgetResponse?> forgetpassword(PramsApi prams) async {
    try {
      var respons = await ApiProvider.post(
        endpoint: Api.forgetPassword,
        data: prams.toJson(),
      );

      if (respons.statusCode == 200) {
        var data = ForgetResponse.fromJson(respons.data);
        log(data.toString());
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
