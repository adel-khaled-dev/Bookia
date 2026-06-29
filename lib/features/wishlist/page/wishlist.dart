import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/padding/padding.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/cartcard.dart';
import 'package:bookia/features/wishlist/cubit/wish_cubit.dart';
import 'package:bookia/features/wishlist/cubit/wish_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Wishlist extends StatelessWidget {
  const Wishlist({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Wishlist",
          style: TextStyles.subtitel.copyWith(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: MyPadding(
        child: RefreshIndicator.adaptive(
          onRefresh: () => context.read<WishCubit>().getWishList(),
          color: AppColor.primary,
          child: Column(
            children: [
              BlocBuilder<WishCubit, WishListState>(
                builder: (context, state) {
                  var cubit = context.read<WishCubit>();
                  return Expanded(
                    child: GridView.builder(
                      //  physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 18,
                        mainAxisSpacing: 14,
                        mainAxisExtent: 279,
                      ),

                      itemCount: cubit.data.length,
                      itemBuilder: (context, index) {
                        var book = cubit.data[index];
                        return CartCard(
                          product: book,
                          onRemove: () {
                            cubit.removeWishList(book.id!);
                          },
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
