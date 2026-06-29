import 'package:bookia/features/home/cubit/home_state.dart';
import 'package:bookia/features/home/data/model/bestseller_respons/bestseller_respons.dart';
import 'package:bookia/features/home/data/model/bestseller_respons/product.dart';
import 'package:bookia/features/home/data/model/sliderrespons/slider.dart';
import 'package:bookia/features/home/data/model/sliderrespons/sliderrespons.dart';
import 'package:bookia/features/home/data/repo/home_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitelState());

  List<Product> products = [];
  List<Slider> sliders = [];

  Future<void> lodingHome() async {
    emit(HomeLodingState());
    var result = await Future.wait([
      HomeRepo.bestSeller(),
      HomeRepo.sliderLoding(),
    ]);
    var bestSeller = result[0] as BestsellerRespons?;
    var slider = result[1] as Sliderrespons?;

    if (bestSeller != null || slider != null) {
      products = bestSeller?.data?.products ?? [];
      sliders = slider?.data?.sliders ?? [];
      emit(HomeLodedState());
    } else {
      emit(HomeErrorState());
    }
  }
}
