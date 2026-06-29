import 'package:bookia/core/Routers/naveg.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:flutter/material.dart';

class BottmNavig extends StatelessWidget {
  const BottmNavig({
    super.key,
    required this.text,
    required this.textButton,
    required this.screen,
  });
  final String text;
  final String textButton;
  final String screen;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyles.semitext.copyWith(
              color: AppColor.dark,
              fontWeight: FontWeight.w400,
            ),
          ),
          InkWell(
            borderRadius: BorderRadius.circular(5),
            onTap: () {
              pushTo(context, screen);
            },
            child: Text(
              textButton,
              style: TextStyles.semitext.copyWith(
                color: AppColor.primary,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
