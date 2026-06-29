import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:flutter/material.dart';

ThemeData themeLight() {
  return ThemeData(
    // AppBar Theme
    scaffoldBackgroundColor: AppColor.background,
    fontFamily: "fontApp",
    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
    ),
    // إضافة تصميم الحقول هنا بشكل موحد
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColor.filled,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.border),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: AppColor.red),
      ),
      hintStyle: TextStyles.hinttext.copyWith(
        color: AppColor.gray,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
