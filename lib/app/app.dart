import 'package:erade_academy_app/app/router.dart';
import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp.router(
      title: 'Erade Academy',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
      theme: ThemeData(
        
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(0, 50),
            elevation: 0,
            backgroundColor: AppColors.primaryColor,
            foregroundColor: AppColors.background,
            textStyle: AppTextStyles.extraBold20,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
        fontFamily: 'Tajawal',
      ), 
    );
  }
}