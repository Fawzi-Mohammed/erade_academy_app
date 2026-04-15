import 'package:erade_academy_app/core/constants/app_texts.dart';
import 'package:erade_academy_app/core/constants/app_routes.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/cubit/onboarding_cubit.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/cubit/onboarding_state.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/widgets/onboarding_dots_indicator.dart';
import 'package:erade_academy_app/features/onboarding_splash/presentation/widgets/onboarding_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../../app/di.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => Di.sl<OnboardingCubit>(),
      child: const _OnboardingView(),
    );
  }
}

class _OnboardingView extends StatelessWidget {
  const _OnboardingView();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        final cubit = context.read<OnboardingCubit>();
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                const Spacer(),
                Expanded(
                  flex: 4,
                  child: PageView.builder(
                    controller: cubit.pageController,
                    itemCount: cubit.pages.length,
                    onPageChanged: cubit.onPageChanged,
                    itemBuilder: (context, index) {
                      return OnboardingItem(item: cubit.pages[index]);
                    },
                  ),
                ),
                const Spacer(),
                OnboardingDotsIndicator(
                  count: cubit.pages.length,
                  controller: cubit.pageController,
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 20,
                  ),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        final isCompleted = await cubit.nextPage();
                        if (isCompleted && context.mounted) {
                          context.go(AppRoutes.authGate);
                        }
                      },
                      child: const Text(AppTexts.next),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
