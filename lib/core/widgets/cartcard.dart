import 'package:bookia/core/Routers/naveg.dart';
import 'package:bookia/core/Routers/route.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/button_container.dart';
import 'package:bookia/features/home/data/model/bestseller_respons/product.dart';
import 'package:flutter/material.dart';

class CartCard extends StatelessWidget {
  const CartCard({super.key, required this.product, this.onRemove});

  final Product product;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        pushTo(context, RouteName.bookDetals, extre: product);
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColor.primaryLight,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              offset: const Offset(4, 6),
              color: AppColor.border,
              blurRadius: 10,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 11, right: 11, top: 11),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 160,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: Image.network(
                    product.image ?? "",
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              10.h,
              SizedBox(
                height: 40,
                child: Text(
                  product.name ?? "",
                  style: TextStyles.semitext.copyWith(
                    fontWeight: FontWeight.w500,
                    color: AppColor.dark,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              10.h,
              Row(
                children: [
                  Text(
                    "₹${product.price}",
                    style: TextStyles.semitext.copyWith(
                      fontWeight: FontWeight.w500,
                      color: AppColor.dark,
                    ),
                  ),
                  const Spacer(),
                  onRemove != null
                      ? IconButton(
                          iconSize: 30,
                          onPressed: onRemove,
                          icon: const Icon(Icons.highlight_remove_outlined),
                        )
                      : ButtonContainer(
                          borderRadius: BorderRadius.circular(4),
                          height: 27,
                          width: 72,
                          lebal: "Buy",
                          colortext: AppColor.background,
                          colorbord: AppColor.dark,
                          color: AppColor.dark,
                        ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
