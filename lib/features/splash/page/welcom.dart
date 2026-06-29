import 'package:bookia/core/Icon_Image/imag_app.dart';
import 'package:bookia/core/Routers/route.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/Routers/naveg.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/button_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Welcom extends StatelessWidget {
  const Welcom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          //الصوره
          Image.asset(
            ImagApp.homePng,
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          //coulmn
          Positioned(
            child: Padding(
              padding: const EdgeInsets.only(right: 20, left: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(flex: 1),
                  SvgPicture.asset(ImagApp.bookiaSvg),
                  28.h,
                  Text(
                    "Order Your Book Now!",
                    style: TextStyles.subtitel.copyWith(
                      fontWeight: FontWeight.w400,
                      color: AppColor.dark,
                    ),
                  ),
                  const Spacer(flex: 2),
                  InkWell(
                    onTap: () {
                      pushTo(context, RouteName.login);
                    },
                    child: ButtonContainer(
                      lebal: "Login",
                      color: AppColor.primary,
                      colorbord: AppColor.primary,
                      colortext: AppColor.background,
                    ),
                  ),
                  15.h,
                  InkWell(
                    onTap: () {
                      pushTo(context, RouteName.register);
                    },
                    child: ButtonContainer(
                      lebal: "Register",
                      color: AppColor.background,
                      colorbord: AppColor.dark,
                      colortext: AppColor.dark,
                    ),
                  ),
                  const Spacer(flex: 1),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
