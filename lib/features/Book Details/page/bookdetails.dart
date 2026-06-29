import 'package:bookia/core/Icon_Image/icon_app.dart';
import 'package:bookia/core/Routers/naveg.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/core/functions/padding/padding.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/button_container.dart';
import 'package:bookia/features/Book%20Details/widget/add_wish_list.dart';
import 'package:bookia/features/home/data/model/bestseller_respons/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class Bookdetails extends StatelessWidget {
  const Bookdetails({super.key, required this.product});
  final Product product;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            pop(context);
          },
          child: Padding(
            padding: const EdgeInsets.only(left: 20),
            child: SvgPicture.asset(
              IconApp.backSvg,
              width: double.infinity,
              height: 50,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: AddWishList(id: product.id!),
          ),
        ],
      ),
      body: MyPadding(
        padding: EdgeInsets.only(right: 20, left: 20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              40.h,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    width: 183,
                    height: 271,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(color: AppColor.gray),
                      ),
                      child: Image.network(product.image!),
                    ),
                  ),
                ],
              ),
              11.h,
              Text(
                product.name!,
                style: TextStyles.titel.copyWith(fontWeight: FontWeight.w800),
              ),
              Text(
                product.category!,
                style: TextStyles.subtitel.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColor.primary,
                ),
              ),
              Text(
                product.description!,
                textAlign: TextAlign.justify,
                style: TextStyles.semitext.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.7,
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SizedBox(
        height: 100,
        child: Padding(
          padding: const EdgeInsets.only(right: 10, left: 10, bottom: 50),
          child: Row(
            children: [
              Text(
                "₹${product.price}",
                style: TextStyles.subtitel.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColor.dark,
                ),
              ),
              const Spacer(),
              ButtonContainer(
                borderRadius: BorderRadius.circular(10),
                height: 50,
                width: 150,
                lebal: "Buy",
                colortext: AppColor.background,
                colorbord: AppColor.dark,
                color: AppColor.dark,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
