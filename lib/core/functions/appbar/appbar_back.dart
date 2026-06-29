import 'package:bookia/core/Icon_Image/icon_app.dart';
import 'package:bookia/core/Routers/naveg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

AppBar appBarBack(BuildContext context) {
  return AppBar(
    automaticallyImplyLeading: false,
    leadingWidth: 90,
    leading: InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        pop(context);
      },
      child: SvgPicture.asset(
        IconApp.backSvg,
        width: double.infinity,
        height: 41,
      ),
    ),
  );
}
