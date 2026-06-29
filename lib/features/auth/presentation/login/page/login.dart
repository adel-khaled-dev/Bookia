import 'dart:developer';

import 'package:bookia/core/Icon_Image/icon_app.dart';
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
import 'package:bookia/features/auth/presentation/login/widgets/container_login.dart';
import 'package:bookia/features/auth/presentation/widgets/bottm_navig.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthSucssesState) {
          log("sucss");
          pushBase(context, RouteName.main);
        } else if (state is AuthErorrState) {
          showMaseg(context, state.massege , StateMesseg.error);
          log("erorr");
          pop(context);
        } else if (state is AuthLodingState) {
          showLoadingDialog(context);
        }
      },
      child: Scaffold(
        appBar: appBarBack(context),
        body: _bodyLogin(),
        bottomNavigationBar: BottmNavig(
          text: "Don’t have an account?",
          textButton: "Register Now",
          screen: RouteName.register,
        ),
      ),
    );
  }

  Widget _bodyLogin() {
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
              29.h,
              Text(
                "Welcome back! Glad\nto see you, Again!",
                style: TextStyles.titel.copyWith(
                  fontWeight: FontWeight.w400,
                  color: AppColor.dark,
                ),
              ),
              32.h,
              FilledText(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter email";
                  }
                  if (!value.contains('@')) {
                    return "Enter a valid email";
                  }
                  return null;
                },
                hintText: "Enter your email",
                controller: cubit.emailController,
              ),
              15.h,
              FilledText(
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return "Please enter password";
                  }
                  return null;
                },
                controller: cubit.passwordController,
                hintText: "Enter your password",
                icon: IconButton(
                  icon: Icon(Icons.remove_red_eye),
                  onPressed: () {},
                ),
              ),
              13.h,
              Row(
                children: [
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      pushTo(context, RouteName.forgotpassword);
                    },
                    child: Text(
                      "Forgot Password?",
                      style: TextStyles.semitext.copyWith(
                        color: AppColor.gray,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
              30.h,
              InkWell(
                onTap: () {
                  if (cubit.fromKey.currentState!.validate()) {
                    cubit.login();
                  }
                },
                child: ButtonContainer(
                  lebal: "login",
                  colortext: AppColor.background,
                  colorbord: AppColor.primary,
                  color: AppColor.primary,
                ),
              ),
              34.h,
              Row(
                children: [
                  Expanded(child: Divider(thickness: 1, color: AppColor.gray)),
                  40.w,
                  Text(
                    "Or",
                    style: TextStyles.semitext.copyWith(
                      color: AppColor.gray,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  40.w,
                  Expanded(child: Divider(thickness: 1, color: AppColor.gray)),
                ],
              ),
              21.h,
              InkWell(
                onTap: () {},
                child: ContainerLogin(
                  text: "Sign in with Google",
                  icon: IconApp.googleSvg,
                ),
              ),
              15.h,
              InkWell(
                onTap: () {},
                child: ContainerLogin(
                  text: "Sign in with Apple",
                  icon: IconApp.appleSvg,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
