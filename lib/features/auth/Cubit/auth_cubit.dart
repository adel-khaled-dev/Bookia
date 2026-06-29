import 'dart:developer';
import 'package:bookia/features/auth/Cubit/auth_state.dart';
import 'package:bookia/core/service/Apis/prams.dart';
import 'package:bookia/features/auth/data/repositories/auth_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitalState());
  final fromKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final conformpasswordController = TextEditingController();
  Future<void> login() async {
    try {
      emit(AuthLodingState());
      var prams = PramsApi(
        email: emailController.text,
        password: passwordController.text,
      );
      var data = await AuthRepo.login(prams);
      if (data != null) {
        emit(AuthSucssesState());
      } else {
        emit(AuthErorrState("Error"));
      }
    } on Exception catch (e) {
      log(e.toString());
    }
  }

  Future<void> register() async {
    try {
      emit(AuthLodingState());
      var prams = PramsApi(
        email: emailController.text,
        name: nameController.text,
        password: passwordController.text,
        passwordConfirm: conformpasswordController.text,
      );
      var data = await AuthRepo.register(prams);
      if (data != null) {
        emit(AuthSucssesState());
      } else {
        emit(AuthErorrState("Error"));
      }
    } on Exception catch (e) {
      log(e.toString());
    }
  }
}
