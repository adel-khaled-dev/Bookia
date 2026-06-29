class OtpState {}

final class OtpInitialState extends OtpState {}

final class OtpSucssesState extends OtpState {
  OtpSucssesState({required this.massege});
  final String massege;
}

final class OtpErrorState extends OtpState {
  OtpErrorState({required this.error});
  final String error;
}
