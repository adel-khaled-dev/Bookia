import 'package:bookia/core/Icon_Image/icon_app.dart';
import 'package:bookia/core/Icon_Image/imag_app.dart';
import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/core/functions/padding/padding.dart';
import 'package:bookia/core/styles/styles.dart';
import 'package:bookia/core/widgets/shimmer.dart';
import 'package:bookia/features/home/cubit/home_cubit.dart';
import 'package:bookia/features/home/cubit/home_state.dart';
import 'package:bookia/features/home/widgets/gridview.dart';
import 'package:bookia/features/home/widgets/slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.filled,
      appBar: AppBar(
        backgroundColor: AppColor.filled,
        surfaceTintColor: Colors.transparent,
        title: SvgPicture.asset(ImagApp.bookiaSvg, width: 100),
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(IconApp.searchSvg),
          ),
        ],
      ),
      body: MyPadding(
        padding: const EdgeInsets.only(right: 20, left: 20, bottom: 3),
        child: RefreshIndicator.adaptive(
          onRefresh: () => context.read<HomeCubit>().lodingHome(),
          color: AppColor.primary,
          child: SingleChildScrollView(
            child: BlocBuilder<HomeCubit, HomeState>(
              builder: (context, state) {
                if (state is HomeLodingState) {
                  return ShimmerHome();
                } else if (state is HomeLodedState) {
                  return Column(
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    //mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      25.h,
                      SliderHome(),
                      52.h,
                      Row(
                        children: [
                          5.w,
                          Text(
                            "Best Seller",
                            style: TextStyles.subtitel.copyWith(
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      15.h,
                      Gridview(),
                      10.h,
                    ],
                  );
                }
                return Text("Error");
              },
            ),
          ),
        ),
      ),
    );
  }
}
