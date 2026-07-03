import 'dart:developer';

import 'package:bookia/core/local/token_shared.dart';
import 'package:bookia/core/service/Apis/api.dart';
import 'package:bookia/core/service/mathod/api_provider.dart';
import 'package:bookia/features/cart/data/model/cart_respons/cart_respons.dart';

class CartRepo {
  //get cart
  static Future<CartRespons?> getCrat() async {
    try {
      var respons = await ApiProvider.get(
        endpoint: Api.getCart,
        header: {"Authorization": "Bearer ${TokenShared.getToken()}"},
      );
      if (respons.statusCode == 200) {
        var data = CartRespons.fromJson(respons.data);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }

  //add cart
  static Future<CartRespons?> addCart(int productId) async {
    try {
      var respons = await ApiProvider.post(
        endpoint: Api.addCart,
        header: {"Authorization": "Bearer ${TokenShared.getToken()}"},
        data: {"product_id": productId},
      );
      if (respons.statusCode == 201) {
        var data = CartRespons.fromJson(respons.data);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }

  //remove cart
  static Future<CartRespons?> removeCart(int cartItemId) async {
    try {
      var respons = await ApiProvider.post(
        endpoint: Api.removeCart,
        header: {"Authorization": "Bearer ${TokenShared.getToken()}"},
        data: {"cart_item_id": cartItemId},
      );
      if (respons.statusCode == 201) {
        var data = CartRespons.fromJson(respons.data);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }

  //update
  static Future<CartRespons?> updateCart(int cartItemId, int quantity) async {
    try {
      var respons = await ApiProvider.post(
        endpoint: Api.updateCart,
        data: {"cart_item_id": cartItemId, "quantity": quantity},
        header: {"Authorization": "Bearer ${TokenShared.getToken()}"},
      );
      if (respons.statusCode == 201) {
        var data = CartRespons.fromJson(respons.data);
        return data;
      } else {
        return null;
      }
    } on Exception catch (e) {
      log(e.toString());
    }
    return null;
  }
}
