import 'package:bookia/features/home/data/model/bestseller_respons/product.dart';
import 'package:bookia/features/wishlist/cubit/wish_state.dart';
import 'package:bookia/features/wishlist/data/repo/wish_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WishCubit extends Cubit<WishListState> {
  WishCubit() : super(WishListInit());
  List<Product> data = [];
  Future<void> getWishList() async {
    emit(WishListLoading());
    var respons = await WishRepo.getWishList();
    if (respons == null) {
      emit(WishListError("No Book"));
    } else {
      data = respons.data?.data ?? [];
      emit(WishListSuccess());
    }
  }

  Future<void> addWishList(int id) async {
    emit(WishListLoading());
    var respons = await WishRepo.addWishList(id);
    if (respons == null) {
      emit(WishListError("Failed To Add"));
    } else {
      data = respons.data?.data ?? [];
      emit(WishListSuccess());
    }
  }

  Future<void> removeWishList(int id) async {
    emit(WishListLoading());
    var respons = await WishRepo.removeWishList(id);
    if (respons == null) {
      emit(WishListError("Failed To Remove"));
    } else {
      data = respons.data?.data ?? [];
      emit(WishListSuccess());
    }
  }
}
