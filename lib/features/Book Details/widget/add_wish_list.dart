import 'package:bookia/core/Routers/naveg.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/loding/loding.dart';
import 'package:bookia/features/Book%20Details/cubit/wishlist_action_cubit.dart';
import 'package:bookia/features/Book%20Details/cubit/wishlist_action_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddWishList extends StatelessWidget {
  const AddWishList({super.key, required this.id});
  final int id;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ActionCubit(),
      child: BlocConsumer<ActionCubit, WishlistActionState>(
        listener: (context, state) {
          if (state is WishListActionLoding) {
            showLoadingDialog(context);
          } else if (state is WishListActionSuscces) {
            showMaseg(context, state.masseg, StateMesseg.sucesss);
            pop(context);
          }
        },
        builder: (context, state) {
          var cubit = context.read<ActionCubit>();
          bool wish = cubit.check(id);
          return IconButton(
            onPressed: () {
              if (wish) {
                cubit.rmoveActionWishlist(id);
              } else {
                cubit.addActionWishlist(id);
              }
            },

            icon: Icon(
              Icons.bookmark_border,
              color: wish ? AppColor.primary : null,
            ),
          );
        },
      ),
    );
  }
}
