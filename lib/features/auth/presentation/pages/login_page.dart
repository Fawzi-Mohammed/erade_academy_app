import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:erade_academy_app/core/utils/validators.dart';
import 'package:erade_academy_app/core/widgets/app_text_form_field.dart';
import 'package:erade_academy_app/features/auth/presentation/widgets/auth_header.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.hederColor,
      body: SafeArea(
        child: Column(
          children: [
            const AuthHeader(),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(38)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 24,
                  ),
                  child: Column(
                    children: [
                      SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'username or email',
                              style: AppTextStyles.medium14.copyWith(
                                color: Colors.black,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const AppTextFormField(
                              isPassword: false,
                              validator: Validators.email,
                              hintText: 'username or email',
                            ),
                            const SizedBox(height: 26),
                            Text(
                              'Password',
                              style: AppTextStyles.medium14.copyWith(
                                color: Colors.black,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 10),
                            AppTextFormField(
                              isPassword: true,
                              validator: Validators.password,
                              hintText: 'Password',
                            ),
                            const SizedBox(height: 14),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  foregroundColor: const Color(0xFF8C8C8C),
                                  textStyle: AppTextStyles.medium14.copyWith(
                                    decoration: TextDecoration.underline,
                                    decorationColor: const Color(0xFF8C8C8C),
                                  ),
                                ),
                                child: const Text('forget your password'),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Spacer(),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: const Text('Log in'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
