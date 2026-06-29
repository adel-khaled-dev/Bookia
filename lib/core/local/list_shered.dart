import 'package:bookia/core/local/shared_pref.dart';

abstract class ListShered {
  static String keyId = "id";

  static void setListId(List<int> id) {
    //list<int> ==>  list<String>
    var wishlistId = id.map((e) => e.toString()).toList();
    //cash list<String>
    SharedPref.setListString(keyId, wishlistId);
  }

  static List<int> getListId() {
    var wishlist = SharedPref.getListString(keyId) ?? [];
    //list<String> ==>  list<int>
    return wishlist.map((e) => int.tryParse(e) ?? 0).toList();
  }
}
