import 'package:bookia/features/cart/cubit/cart_state.dart';
import 'package:bookia/features/cart/data/model/cart_respons/cart_item.dart';
import 'package:bookia/features/cart/data/repo/cart_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartCubit extends Cubit<CartState> {
  CartCubit() : super(CartInitial());
  List<CartItem> cartItems = [];
  //get cart
  Future<void> getCart() async {
    emit(CartLoading());
    var respons = await CartRepo.getCrat();
    if (respons != null) {
      cartItems = respons.data?.cartItems ?? [];
      emit(CartSuccess(respons.message!));
    } else {
      emit(CartError("يوجد خطا"));
    }
  }

  //add cart
  Future<void> addCart(int productId) async {
    emit(CartLoading());
    var respons = await CartRepo.addCart(productId);
    if (respons != null) {
      cartItems = respons.data?.cartItems ?? [];
      emit(CartSuccess(respons.message!));
    } else {
      emit(CartError("يوجد خطا"));
    }
  }

  //remove cart
  Future<void> removeCart(int cartItemId) async {
    emit(CartLoading());
    var respons = await CartRepo.removeCart(cartItemId);
    if (respons != null) {
      cartItems = respons.data?.cartItems ?? [];
     emit(CartSuccess(respons.message!));
    } else {
      emit(CartError("يوجد خطا"));
    }
  }

  //Update cart
  Future<void> updateCart(int cartItemId, int quantity) async {
    emit(CartLoading());
    var respons = await CartRepo.updateCart(cartItemId, quantity);
    if (respons != null) {
      cartItems = respons.data?.cartItems ?? [];
       emit(CartSuccess(respons.message!));
    } else {
      emit(CartError("يوجد خطا"));
    }
  }
}
