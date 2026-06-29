class WishlistActionState {}

class WishListActionInit extends WishlistActionState {}

class WishListActionLoding extends WishlistActionState {}

class WishListActionSuscces extends WishlistActionState {
  WishListActionSuscces(this.masseg);
  String masseg;
}

class WishListActionError extends WishlistActionState {
  WishListActionError(this.masseg);
   String masseg;
}
