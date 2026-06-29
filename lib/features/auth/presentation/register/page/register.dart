import 'dart:developer';

import 'package:bookia/core/Routers/naveg.dart';
import 'package:bookia/core/Routers/route.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/appbar/appbar_back.dart';
import 'package:bookia/core/functions/loding/loding.dart';
import 'package:bookia/core/functions/padding/padding.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/button_container.dart';
import 'package:bookia/core/widgets/filled_text.dart';
import 'package:bookia/features/auth/Cubit/auth_cubit.dart';
import 'package:bookia/features/auth/Cubit/auth_state.dart';
import 'package:bookia/features/auth/presentation/widgets/bottm_navig.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSucssesState) {
          log("sucss");
          pushBase(context, RouteName.main);
        } else if (state is AuthErorrState) {
          showMaseg(context, state.massege, StateMesseg.error);
          log("erorr");
          pop(context);
        } else if (state is AuthLodingState) {
          showLoadingDialog(context);
        }
      },
      child: Scaffold(
        appBar: appBarBack(context),
        body: _bodyRegister(context),
        bottomNavigationBar: BottmNavig(
          screen: RouteName.login,
          text: "Already have an account?",
          textButton: " Login Now",
        ),
      ),
    );
  }

  Widget _bodyRegister(BuildContext context) {
    var cubit = context.read<AuthCubit>();
    return MyPadding(
      child: SingleChildScrollView(
        child: Form(
          autovalidateMode: AutovalidateMode.onUnfocus,
          key: cubit.fromKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              28.h,
              Text(
                "Hello! Register to get\nstarted",
                style: TextStyles.titel.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColor.dark,
                ),
              ),
              32.h,
              FilledText(
                hintText: "Username",
                controller: cubit.nameController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter username";
                  }
                  return null;
                },
              ),
              11.h,
              FilledText(
                hintText: "Email",
                controller: cubit.emailController,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter email";
                  }
                  return null;
                },
              ),
              11.h,
              FilledText(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter password";
                  }
                  return null;
                },
                hintText: "Password",
                controller: cubit.passwordController,
              ),
              11.h,
              FilledText(
                validator: (value) {
                  if (value != cubit.passwordController.text) {
                    return "Please enter Confirm password";
                  }
                  return null;
                },
                hintText: "Confirm password",
                controller: cubit.conformpasswordController,
              ),
              30.h,
              InkWell(
                onTap: () {
                  if (cubit.fromKey.currentState!.validate()) {
                    cubit.register();
                  }
                },
                child: ButtonContainer(
                  lebal: "Register",
                  colortext: AppColor.background,
                  colorbord: AppColor.primary,
                  color: AppColor.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
