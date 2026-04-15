import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:erade_academy_app/core/constants/app_routes.dart';
import 'package:erade_academy_app/core/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AuthGatePage extends StatelessWidget {
  const AuthGatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Spacer(),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Text(
                    AppTexts.welcome,
                    style: AppTextStyles.extraBold40,
                  ),
                ),
              ),
              Spacer(flex: 2),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.loginAsVisitorButtonColor,
                    textStyle: AppTextStyles.medium14.copyWith(
                      color: AppColors.loginAsVisitorButtonColor,
                      decoration: TextDecoration.underline,
                      decorationThickness: 1,
                      decorationColor: AppColors.loginAsVisitorButtonColor,
                    ),
                  ),
                  child: Text(AppTexts.loginAsVisitor),
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.push(AppRoutes.login),
                  child: Text(AppTexts.login),
                ),
              ),
              SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.push(AppRoutes.signUp),
                  child: Text(AppTexts.signUp),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
