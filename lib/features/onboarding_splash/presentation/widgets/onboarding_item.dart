import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:erade_academy_app/core/constants/app_texts.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/models/onboarding_item_model.dart';
import 'package:flutter/material.dart';

class OnboardingItem extends StatelessWidget {
  final OnboardingItemModel item;
  const OnboardingItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double maxCircleSize = constraints.maxWidth * 0.90;

          return Column(
            children: [
              Center(
                child: Container(
                  width: maxCircleSize,
                  height: maxCircleSize,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.containerBackgroundColor,
                  ),
                ),
              ),
              const SizedBox(height: 30),

              Text(
                AppTexts.lorem,
                style: AppTextStyles.medium14.copyWith(
                  overflow: TextOverflow.ellipsis,
                ),
                textAlign: TextAlign.center,
                softWrap: true,
                maxLines: 3,
              ),
            ],
          );
        },
      ),
    );
  }
}
