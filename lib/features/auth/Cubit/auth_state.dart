class AuthState {}

class AuthInitalState extends AuthState {}

class AuthLodingState extends AuthState {}

class AuthSucssesState extends AuthState {}

class AuthErorrState extends AuthState {
  final String massege;
  AuthErorrState(this.massege);
}
