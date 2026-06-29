import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:flutter/material.dart';

class FilledText extends StatelessWidget {
  const FilledText({
    super.key,
    required this.hintText,
    this.icon,
    this.controller,
    this.validator,
  });
  final String hintText;
  final IconButton? icon;
  final TextEditingController? controller;
  final FormFieldValidator? validator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: validator,
      controller: controller,
      decoration: InputDecoration(
        fillColor: AppColor.filled,
        filled: true,
        hintText: hintText,
        suffixIcon: icon,

        hintStyle: TextStyles.hinttext.copyWith(
          color: AppColor.gray,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}
