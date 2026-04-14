import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_keys.dart';
import '../../../../../core/services/local_storage_service.dart';
import '../models/onboarding_item_model.dart';
import 'onboarding_state.dart';

class OnboardingCubit extends Cubit<OnboardingState> {
  final LocalStorageService localStorageService;
  final PageController pageController = PageController();

  OnboardingCubit(this.localStorageService) : super(const OnboardingState());

  final List<OnboardingItemModel> pages = const [
    OnboardingItemModel(
      imagePath: 'assets/images/onboarding_1.png',
      title: 'Learn smarter',
      description: 'Access lessons and learning tools in a simple way.',
    ),
    OnboardingItemModel(
      imagePath: 'assets/images/onboarding_2.png',
      title: 'Track your progress',
      description: 'Follow your learning journey step by step.',
    ),
    OnboardingItemModel(
      imagePath: 'assets/images/onboarding_3.png',
      title: 'Stay connected',
      description: 'Join your academy experience from anywhere.',
    ),
  ];

  void onPageChanged(int index) {
    emit(
      state.copyWith(
        currentPage: index,
        isLastPage: index == pages.length - 1,
      ),
    );
  }

  Future<void> nextPage() async {
    if (state.isLastPage) {
      await completeOnboarding();
      return;
    }

    await pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // Future<void> skipToLastPage() async {
  //   await pageController.animateToPage(
  //     pages.length - 1,
  //     duration: const Duration(milliseconds: 300),
  //     curve: Curves.easeInOut,
  //   );
  // }

  Future<void> completeOnboarding() async {
    await localStorageService.setBool(AppKeys.onboardingDone, true);
  }

  @override
  Future<void> close() {
    pageController.dispose();
    return super.close();
  }
}