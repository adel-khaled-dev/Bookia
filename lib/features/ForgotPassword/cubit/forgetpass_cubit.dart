import 'package:bookia/features/ForgotPassword/cubit/forgetpass_state.dart';
import 'package:bookia/features/ForgotPassword/data/repo/forgetpass_repo.dart';
import 'package:bookia/core/service/Apis/prams.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgetpassCubit extends Cubit<ForgetpassState> {
  ForgetpassCubit() : super(ForgetinitilState());
  final emailController = TextEditingController();
  final fromKey = GlobalKey<FormState>();
  Future<void> forgetPass() async {
    var prams = PramsApi(email: emailController.text);
    var data = await ForgetpassRepo.forgetpassword(prams);
    if (data != null) {
      emit(ForgetSucssState(massege: "sucsses"));
    } else {
      emit(ForgetErrorState(error: "error"));
    }
  }
}
