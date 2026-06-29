class WishListState {}

class WishListInit extends WishListState {}

class WishListLoading extends WishListState {}

class WishListSuccess extends WishListState {}

class WishListError extends WishListState {
  final String message;
  WishListError(this.message);
}
