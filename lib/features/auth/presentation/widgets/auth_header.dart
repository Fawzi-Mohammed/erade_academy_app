import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:erade_academy_app/core/constants/app_routes.dart';
import 'package:erade_academy_app/core/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_svg/svg.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 35,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        color: AppColors.hederColor,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: IconButton(
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go(AppRoutes.authGate);
                  }
                },
                icon: SvgPicture.asset(
                  AppImages.backIcon,
                  width: 12,
                  height: 20,
                ),
              ),
            ),
            Center(child: Text(title, style: AppTextStyles.medium16)),
          ],
        ),
      ),
    );
  }
}
