import 'dart:developer';

import 'package:bookia/core/Icon_Image/imag_app.dart';
import 'package:bookia/core/Routers/naveg.dart';
import 'package:bookia/core/Routers/route.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/features/splash/cubit/splash_cubit.dart';
import 'package:bookia/features/splash/cubit/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Splach extends StatelessWidget {
  const Splach({super.key});

  // void initState() {
  //   super.initState();
  //   Future.delayed(const Duration(seconds: 2), () {
  //     if (mounted) {
  //       if (HelperShared.getToken().isEmpty) {
  //         pushReplacement(context, RouteName.welcome);
  //       } else {
  //         pushReplacement(context, RouteName.main);
  //       }
  //     }
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashCubit, SplashState>(
      listener: (context, state) {
        if (state is SplashSucssesState) {
          log("SPLASH STATE: $state");
          pushBase(context, RouteName.main);
        } else if (state is SplashErrorState) {
          log("GOING TO WELCOME");
          pushReplacement(context, RouteName.welcome);
        }
      },
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(child: SvgPicture.asset(ImagApp.bookiaSvg)),
            9.h,
            Text("Order Your Book Now!"),
          ],
        ),
      ),
    );
  }
}
