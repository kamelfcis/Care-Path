import 'package:bloc/bloc.dart';
import 'package:detect_ovarian_cancer/core/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';
part 'on_boarding_state.dart';

class OnBoardingCubit extends Cubit<int> {
  OnBoardingCubit() : super(0);
  final PageController pageController = PageController();
  // next page
  void nextPage() {
    if (state < AppConstants.onBoardingList.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
      emit(state + 1);
    } else {
      emit(state + 1);
    }
  }

  // on page changed
  void onPageChanged(int index) {
    emit(index);
  }

  // dispose
  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}
