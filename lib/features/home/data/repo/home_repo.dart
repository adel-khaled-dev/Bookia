import 'dart:developer';

import 'package:bookia/core/service/Apis/api.dart';
import 'package:bookia/core/service/mathod/api_provider.dart';
import 'package:bookia/features/home/data/model/bestseller_respons/bestseller_respons.dart';

import 'package:bookia/features/home/data/model/sliderrespons/sliderrespons.dart';

class HomeRepo {
  static Future<Sliderrespons?> sliderLoding() async {
    try {
      var respons = await ApiProvider.get(endpoint: Api.slider);
      if (respons.statusCode == 200) {
        var data = Sliderrespons.fromJson(respons.data);
        return data;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }

  static Future<BestsellerRespons?> bestSeller() async {
    try {
      var respons = await ApiProvider.get(endpoint: Api.productsbestseller);
      if (respons.statusCode == 200) {
        var data = BestsellerRespons.fromJson(respons.data);
        return data;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }
}
