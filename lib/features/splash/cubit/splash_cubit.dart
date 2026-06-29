import 'dart:developer';

import 'package:bookia/core/local/token_shared.dart';
import 'package:bookia/features/profile/data/repo/profile_repo.dart';
import 'package:bookia/features/splash/cubit/splash_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashCubit extends Cubit<SplashState> {
  SplashCubit() : super(SplashInitState());

  Future<void> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 3));
    log("TOKEN: ${TokenShared.getToken()}"); //
    if (TokenShared.getToken().isEmpty) {
      emit(SplashErrorState());
      return;
    }
    var data = await ProfileRepo.getProfile();

    if (data != null) {
      emit(SplashSucssesState());
    } else {
      emit(SplashErrorState());
    }
  }
}
