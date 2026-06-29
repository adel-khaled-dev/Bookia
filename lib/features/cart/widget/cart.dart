import 'package:flutter/material.dart';
import 'package:bookia/core/Icon_Image/imag_app.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/core/functions/padding/padding.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  int i = 0;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 105,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColor.background,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColor.filled),
        boxShadow: [
          BoxShadow(
            blurStyle: BlurStyle.outer,
            blurRadius: 0.01,
            spreadRadius: 0.1,
          ),
        ],
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(7),
            child: SvgPicture.asset(
              ImagApp.successmarkSvg,
              width: 80,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          19.w,
          MyPadding(
            padding: EdgeInsets.only(top: 5, bottom: 5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "The Republis",
                  style: TextStyles.subtitel.copyWith(
                    color: AppColor.gray,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                11.h,
                Text(
                  "₹285",
                  style: TextStyles.semitext.copyWith(
                    color: AppColor.dark,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                5.h,
                Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          i++;
                        });
                      },
                      child: Icon(Icons.add),
                    ),
                    5.w,
                    Text("$i", style: TextStyle(fontSize: 18)),
                    5.w,
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (i > 0) {
                            i--;
                          }
                        });
                      },
                      child: Icon(Icons.remove),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Spacer(),
          Icon(Icons.remove_circle),
          5.w,
          
        ],
      ),
    );
  }
}
