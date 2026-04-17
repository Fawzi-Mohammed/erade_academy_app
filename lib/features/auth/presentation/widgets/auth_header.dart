import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/constants/app_images.dart';
import 'package:erade_academy_app/core/constants/app_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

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
                onPressed: () => Navigator.of(context).maybePop(),
                icon: SvgPicture.asset(
                  AppImages.backIcon,
                  width: 12,
                  height: 20,
                ),
              ),
            ),
            const Center(
              child: Text(
                AppTexts.login,
                style: TextStyle(
                  color: Color(0xFF111111),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
