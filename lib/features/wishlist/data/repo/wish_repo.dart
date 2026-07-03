import 'dart:developer';

import 'package:bookia/core/local/list_shered.dart';
import 'package:bookia/core/local/token_shared.dart';
import 'package:bookia/core/service/Apis/api.dart';
import 'package:bookia/core/service/mathod/api_provider.dart';
import 'package:bookia/features/home/data/model/bestseller_respons/product.dart';
import 'package:bookia/features/wishlist/data/wishrespons/wishrespons.dart';

class WishRepo {
  //get wish list
  static Future<Wishrespons?> getWishList() async {
    try {
      var respons = await ApiProvider.get(
        endpoint: Api.wishlist,
        header: {"Authorization": "Bearer ${TokenShared.getToken()}"},
      );
      if (respons.statusCode == 200) {
        var data = Wishrespons.fromJson(respons.data);
        wishCashlist(data.data?.data ?? []);
        return data;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }
  //  add wish list

  static Future<Wishrespons?> addWishList(int id) async {
    try {
      var respons = await ApiProvider.post(
        endpoint: Api.addtowishlist,
        data: {"product_id": id},
        header: {"Authorization": "Bearer ${TokenShared.getToken()}"},
      );
      if (respons.statusCode == 200) {
        var data = Wishrespons.fromJson(respons.data);
        wishCashlist(data.data?.data ?? []);
        return data;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }

  // remove wish list
  static Future<Wishrespons?> removeWishList(int id) async {
    try {
      var respons = await ApiProvider.post(
        endpoint: Api.removefromwishlist,
        data: {"product_id": id},
        header: {"Authorization": "Bearer ${TokenShared.getToken()}"},
      );
      if (respons.statusCode == 200) {
        var data = Wishrespons.fromJson(respons.data);
        wishCashlist(data.data?.data ?? []);
        return data;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }

  static void wishCashlist(List<Product> id) {
    List<int> wishIds = [];
    wishIds = id.map((e) => e.id ?? 0).toList();
    ListShered.setListId(wishIds);
  }
}
