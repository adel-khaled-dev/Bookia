import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/padding/padding.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/button_container.dart';
import 'package:bookia/features/cart/widget/cart.dart';
import 'package:flutter/material.dart';

class Mycart extends StatelessWidget {
  const Mycart({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "My Cart",
          style: TextStyles.subtitel.copyWith(fontWeight: FontWeight.w600),
        ),
      ),
      body: MyPadding(
        padding: const EdgeInsets.only(right: 18, left: 18, bottom: 22),

        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: 2,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 7, top: 5),
                    child: Cart(),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(10),
        child: SizedBox(
          height: 60,

          width: double.infinity,
          child: ButtonContainer(
            lebal: "Checkout",
            colortext: AppColor.background,
            colorbord: AppColor.primary,
            color: AppColor.primary,
          ),
        ),
      ),
    );
  }
}
