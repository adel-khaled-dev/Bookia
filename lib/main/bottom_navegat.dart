import 'package:bookia/core/Icon_Image/icon_button.dart';
import 'package:bookia/features/cart/page/mycart.dart';
import 'package:bookia/features/home/cubit/home_cubit.dart';
import 'package:bookia/features/home/page/home.dart';
import 'package:bookia/features/wishlist/cubit/wish_cubit.dart';
import 'package:bookia/features/wishlist/page/wishlist.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BottomNavegat extends StatefulWidget {
  const BottomNavegat({super.key});

  @override
  State<BottomNavegat> createState() => _BottomNavegatState();
}

class _BottomNavegatState extends State<BottomNavegat> {
  int currentIndex = 0;
  final List<Widget> screens = [
    BlocProvider(create: (context) => HomeCubit()..lodingHome(), child: Home()),
    BlocProvider(
      create: (context) => WishCubit()..getWishList(),
      child: Wishlist(),
    ),
    Mycart(),
    Center(child: Text("Profile Screen")),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: screens),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset(IconAppButton.homeSvg),
            label: "home",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(IconAppButton.bookmartSvg),
            label: "favort",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(IconAppButton.categorySvg),
            label: "category",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset(IconAppButton.profileSvg),
            label: "profile",
          ),
        ],
      ),
    );
  }
}
