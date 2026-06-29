import 'package:bookia/core/service/Apis/prams.dart';
import 'package:bookia/features/Otp/cubit/otp_state.dart';
import 'package:bookia/features/Otp/data/repo/otp_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OtpCubit extends Cubit<OtpState> {
  OtpCubit() : super(OtpInitialState());
  final fromKey = GlobalKey<FormState>();

  final codeController = TextEditingController();

  Future<void> checkOtp({String? email}) async {
    var prams = PramsApi(email: email, verifyCode: codeController.text);
    var data = await OtpRepo.otpCheck(prams);
    if (data != null) {
      emit(OtpSucssesState(massege: "sucess"));
    } else {
      emit(OtpErrorState(error: "error"));
    }
  }
}
