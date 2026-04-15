import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingDotsIndicator extends StatelessWidget {
  final int count;
  final PageController controller;
  const OnboardingDotsIndicator({
    super.key,
    required this.count,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SmoothPageIndicator(
      controller: controller,
      count: count,
      effect: ExpandingDotsEffect(
        dotHeight: 8,
        dotWidth: 8,
        activeDotColor: AppColors.primaryColor,
        dotColor: AppColors.inactiveColor,
      ),
    );
  }
}
