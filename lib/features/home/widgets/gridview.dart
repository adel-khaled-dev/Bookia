import 'package:bookia/core/widgets/cartcard.dart';
import 'package:bookia/features/home/cubit/home_cubit.dart';
import 'package:bookia/features/home/cubit/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Gridview extends StatelessWidget {
  const Gridview({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        var product = context.read<HomeCubit>();

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 18,
            mainAxisSpacing: 14,
            mainAxisExtent: 279,
          ),
          itemCount: product.products.length,
          itemBuilder: (context, index) {
            var book = product.products[index];
            return CartCard(product: book);
          },
        );
      },
    );
  }
}
