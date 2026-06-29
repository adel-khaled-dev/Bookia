import 'package:bookia/core/local/list_shered.dart';
import 'package:bookia/features/Book%20Details/cubit/wishlist_action_state.dart';
import 'package:bookia/features/wishlist/data/repo/wish_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActionCubit extends Cubit<WishlistActionState> {
  ActionCubit() : super(WishListActionInit());

  //Add Action
  Future<void> addActionWishlist(int id) async {
    emit(WishListActionLoding());
    var data = await WishRepo.addWishList(id);
    ListShered.setListId(
      (data?.data?.data ?? []).map((e) => e.id ?? 0).toList(),
    );
    check(id);
    if (data != null && check(id) == true) {
      emit(WishListActionSuscces(data.message ?? ""));
    } else {
      emit(WishListActionError("يوجد خطأ"));
    }
  }

  //remove Action
  Future<void> rmoveActionWishlist(int id) async {
    emit(WishListActionLoding());
    var data = await WishRepo.removeWishList(id);
    ListShered.setListId(
      (data?.data?.data ?? []).map((e) => e.id ?? 0).toList(),
    );
    check(id);
    if (data != null && check(id) == true) {
      emit(WishListActionSuscces(data.message ?? ""));
    } else {
      emit(WishListActionError("يوجد خطأ"));
    }
  }

  bool check(int id) {
    var dataId = ListShered.getListId();
    return dataId.contains(id);
  }
}
