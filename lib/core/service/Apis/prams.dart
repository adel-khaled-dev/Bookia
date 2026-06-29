class PramsApi {
  String? name;
  String? email;
  String? password;
  String? passwordConfirm;
  String? verifyCode;
  String? productId;

  PramsApi({
    this.name,
    this.email,
    this.password,
    this.passwordConfirm,
    this.verifyCode,
    this.productId,
  });

  Map<String, dynamic> toJson() {
    {
      return {
        "name": name,
        "email": email,
        "password": password,
        "password_confirmation": passwordConfirm,
        "verify_code": verifyCode,
        "product_id": productId,
      };
    }
  }
}
