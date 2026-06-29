import 'package:bookia/core/color/colors.dart';
import 'package:bookia/core/functions/ext/sized.dart';
import 'package:bookia/features/home/cubit/home_cubit.dart';
import 'package:bookia/features/home/cubit/home_state.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class SliderHome extends StatefulWidget {
  const SliderHome({super.key});

  @override
  State<SliderHome> createState() => _SliderHomeState();
}

int curentIndex = 0;

class _SliderHomeState extends State<SliderHome> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      builder: (context, state) {
        var cubit = context.read<HomeCubit>();
        return Column(
          children: [
            CarouselSlider.builder(
              itemCount: cubit.sliders.length,
              itemBuilder:
                  (BuildContext context, int itemIndex, int pageViewIndex) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.network(
                        cubit.sliders[itemIndex].image ?? "",
                        fit: BoxFit.cover,
                        width: double.infinity,
                        errorBuilder: (context, error, stackTrace) =>
                            Text("Error"),
                      ),
                    );
                  },

              options: CarouselOptions(
                height: 150,
                viewportFraction: 1,
                enableInfiniteScroll: true,
                autoPlay: true,
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                enlargeCenterPage: true,
                enlargeFactor: 0.3,

                onPageChanged: (index, reason) {
                  setState(() {
                    curentIndex = index;
                  });
                },
              ),
            ),
            10.h,
            SizedBox(
              height: 10,
              child: AnimatedSmoothIndicator(
                activeIndex: curentIndex,
                count: cubit.sliders.isEmpty ? 1 : cubit.sliders.length,
                effect: ExpandingDotsEffect(
                  dotHeight: 10.0,
                  dotWidth: 10.0,
                  activeDotColor: AppColor.primary,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
