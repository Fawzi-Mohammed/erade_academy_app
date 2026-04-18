import 'package:erade_academy_app/app/di.dart';
import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:erade_academy_app/core/constants/app_routes.dart';
import 'package:erade_academy_app/core/constants/app_texts.dart';
import 'package:erade_academy_app/core/utils/validators.dart';
import 'package:erade_academy_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:erade_academy_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:erade_academy_app/features/auth/presentation/widgets/auth_form_layout.dart';
import 'package:erade_academy_app/features/auth/presentation/widgets/labeled_auth_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => Di.sl<AuthCubit>(),
      child: const _LoginPageView(),
    );
  }
}

class _LoginPageView extends StatefulWidget {
  const _LoginPageView();

  @override
  State<_LoginPageView> createState() => _LoginPageViewState();
}

class _LoginPageViewState extends State<_LoginPageView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<AuthCubit>().login(
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) =>
          previous.status != current.status &&
          (current.status == AuthRequestStatus.failure ||
              current.status == AuthRequestStatus.success),
      listener: (context, state) {
        if (state.status == AuthRequestStatus.failure) {
          _showMessage(
            context: context,
            message: state.message,
            backgroundColor: Colors.red.shade600,
          );
          context.read<AuthCubit>().clearState();
          return;
        }

        if (state.status != AuthRequestStatus.success) {
          return;
        }

        _showMessage(
          context: context,
          message: state.message.isEmpty ? 'Login successful.' : state.message,
          backgroundColor: AppColors.primaryColor,
        );
        context.read<AuthCubit>().clearState();
      },
      builder: (context, state) {
        return AuthFormLayout(
          title: AppTexts.login,
          actionText: AppTexts.login,
          formKey: _formKey,
          isLoading: state.status == AuthRequestStatus.loading,
          onActionPressed: () => _onLoginPressed(context),
          fields: [
            LabeledAuthTextField(
              label: AppTexts.email,
              hintText: AppTexts.email,
              validator: Validators.email,
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
            ),
            LabeledAuthTextField(
              label: AppTexts.password,
              hintText: AppTexts.password,
              isPassword: true,
              validator: Validators.password,
              controller: _passwordController,
              bottomSpacing: 12,
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => context.push(AppRoutes.forgetPassword),
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  foregroundColor: AppColors.forgetPasswordTextButtonColor,
                  textStyle: AppTextStyles.regular14.copyWith(
                    decoration: TextDecoration.underline,
                    decorationColor: AppColors.forgetPasswordTextButtonColor,
                  ),
                ),
                child: const Text(AppTexts.forgetYourPassword),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showMessage({
    required BuildContext context,
    required String message,
    required Color backgroundColor,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), backgroundColor: backgroundColor),
      );
  }
}
