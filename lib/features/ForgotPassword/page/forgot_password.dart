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
import 'package:bookia/features/ForgotPassword/cubit/forgetpass_cubit.dart';
import 'package:bookia/features/ForgotPassword/cubit/forgetpass_state.dart';
import 'package:bookia/features/auth/presentation/widgets/bottm_navig.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<ForgetpassCubit>();
    return BlocListener<ForgetpassCubit, ForgetpassState>(
      listener: (context, state) {
        if (state is ForgetSucssState) {
          showMaseg(context, state.massege, StateMesseg.sucesss);
          pushReplacement(
            context,
            RouteName.otp,
            extra: cubit.emailController.text,
          );
        } else if (state is ForgetErrorState) {
          showMaseg(context, state.error, StateMesseg.error);
          return;
        }
      },
      child: Scaffold(
        appBar: appBarBack(context),
        body: MyPadding(
          child: SingleChildScrollView(
            child: Form(
              key: cubit.fromKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  30.h,
                  Text(
                    "Forgot Password?",
                    style: TextStyles.titel.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColor.dark,
                    ),
                  ),
                  10.h,
                  Text(
                    "Don't worry! It occurs. Please enter the email\naddress linked with your account.",
                    style: TextStyles.semitext.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColor.gray,
                    ),
                  ),
                  30.h,
                  FilledText(
                    hintText: "Enter your email",
                    controller: cubit.emailController,
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return "Enter the Email";
                      }
                      if (!value.contains('@')) {
                        return "Enter the Email";
                      }

                      return null;
                    },
                  ),
                  38.h,
                  InkWell(
                    onTap: () {
                      if (cubit.fromKey.currentState!.validate()) {
                        cubit.forgetPass();
                      }
                    },
                    child: ButtonContainer(
                      lebal: "Send Code",
                      colortext: AppColor.background,
                      colorbord: AppColor.primary,
                      color: AppColor.primary,
                    ),
                  ),
                  370.h,
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: SizedBox(
          height: 100,
          child: BottmNavig(
            text: "Remember Password?",
            textButton: " Login",
            screen: RouteName.login,
          ),
        ),
      ),
    );
  }
}
