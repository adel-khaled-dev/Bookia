import 'package:bookia/core/Routers/naveg.dart';
import 'package:bookia/core/Routers/route.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/appbar/appbar_back.dart';
import 'package:bookia/core/functions/loding/loding.dart';
import 'package:bookia/core/functions/padding/padding.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/button_container.dart';
import 'package:bookia/features/Otp/cubit/otp_cubit.dart';
import 'package:bookia/features/Otp/cubit/otp_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pinput/pinput.dart';

class OTP extends StatelessWidget {
  final String emailControl;
  const OTP({super.key, required this.emailControl});

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<OtpCubit>();
    return BlocListener<OtpCubit, OtpState>(
      listener: (context, state) {
        if (state is OtpSucssesState) {
          pushBase(context, RouteName.creatpassword);
        } else if (state is OtpErrorState) {
          showMaseg(context, state.error, StateMesseg.error);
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
                  28.h,
                  Text(
                    "OTP Verification",
                    style: TextStyles.titel.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColor.dark,
                    ),
                  ),
                  10.h,
                  Text(
                    "Enter the verification code we just sent on\nyour email address.",
                    style: TextStyles.semitext.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColor.gray,
                    ),
                  ),
                  35.h,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Pinput(
                        validator: (value) {
                          if (value == null) {
                            return "Enter the code";
                          }
                          return null;
                        },
                        controller: cubit.codeController,
                        length: 6,
                        defaultPinTheme: PinTheme(
                          margin: EdgeInsets.only(right: 3, left: 3),
                          width: 48,
                          height: 60,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              width: 2,
                              color: AppColor.primary,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  35.h,
                  InkWell(
                    onTap: () {
                      if (cubit.fromKey.currentState!.validate()) {
                        cubit.checkOtp(email: emailControl);
                      }
                    },
                    child: ButtonContainer(
                      lebal: "Verify",
                      colortext: AppColor.background,
                      colorbord: AppColor.primary,
                      color: AppColor.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        bottomNavigationBar: SizedBox(
          height: 50,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Didn’t received code?",
                style: TextStyles.semitext.copyWith(color: AppColor.dark),
              ),
              InkWell(
                onTap: () {},
                child: Text(
                  " Resent",
                  style: TextStyles.semitext.copyWith(color: AppColor.primary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
