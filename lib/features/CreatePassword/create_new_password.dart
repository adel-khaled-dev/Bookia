import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/appbar/appbar_back.dart';
import 'package:bookia/core/functions/padding/padding.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/button_container.dart';
import 'package:bookia/core/widgets/filled_text.dart';
import 'package:flutter/material.dart';

class CreateNewPassword extends StatelessWidget {
  const CreateNewPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarBack(context),
      body: MyPadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            28.h,
            Text(
              "Create new password",
              style: TextStyles.titel.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColor.dark,
              ),
            ),
            10.h,
            Text(
              "Your new password must be unique from those\npreviously used.",
              style: TextStyles.semitext.copyWith(
                fontWeight: FontWeight.w400,
                color: AppColor.gray,
              ),
            ),
            32.h,
            FilledText(hintText: "New Password"),
            15.h,
            FilledText(hintText: "Confirm Password"),
            40.h,
            InkWell(
              onTap: () {},
              child: ButtonContainer(
                lebal: "Reset Password",
                colortext: AppColor.background,
                colorbord: AppColor.primary,
                color: AppColor.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
