import 'package:erade_academy_app/app/di.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:erade_academy_app/core/constants/app_keys.dart';
import 'package:erade_academy_app/core/constants/app_routes.dart';
import 'package:erade_academy_app/core/constants/app_images.dart';
import 'package:erade_academy_app/core/services/local_storage_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _navigateNext());
  }

  Future<void> _navigateNext() async {
    await Future<void>.delayed(const Duration(milliseconds: 700));

    final onboardingDone = Di.sl<LocalStorageService>().getBool(
      AppKeys.onboardingDone,
    );

    if (!mounted) return;

    context.go(onboardingDone ? AppRoutes.authGate : AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    final logoWidth = (shortestSide * 0.28).clamp(84.0, 132.0);

    return Scaffold(
      backgroundColor: const Color(0xFFF2F3F3),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppImages.logo, width: logoWidth),
            const SizedBox(height: 20),
            const Text('Irada Academy', style: AppTextStyles.extraBold16),
          ],
        ),
      ),
    );
  }
}
