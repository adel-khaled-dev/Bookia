class ForgetpassState {}

class ForgetinitilState extends ForgetpassState {}

class ForgetSucssState extends ForgetpassState {
  final String massege;
  ForgetSucssState({required this.massege});
}

class ForgetErrorState extends ForgetpassState {
  final String error;
  ForgetErrorState({required this.error});
}
