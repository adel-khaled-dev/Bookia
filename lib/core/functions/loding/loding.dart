import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

void showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: AppColor.dark.withValues(alpha: 0.7),
    builder: (context) =>
        Center(child: Lottie.asset("assets/icons/BookLoader.json")),
  );
}

enum StateMesseg { sucesss, error }

void showMaseg(BuildContext context, String maseg, StateMesseg states) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: states == StateMesseg.sucesss
          ? AppColor.primary
          : AppColor.red,
      elevation: 0,
      duration: Duration(milliseconds: 300),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      content: Row(
        children: [
          states == StateMesseg.sucesss
              ? Icon(Icons.turned_in_not, color: AppColor.dark)
              : Icon(Icons.error, color: AppColor.dark),
          10.w,
          Text(
            maseg,
            style: TextStyle(color: AppColor.dark, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    ),
  );
}
