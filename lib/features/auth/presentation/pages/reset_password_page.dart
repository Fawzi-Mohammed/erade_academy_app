import 'package:erade_academy_app/app/di.dart';
import 'package:erade_academy_app/core/Theme/app_colors.dart';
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

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key, this.email, this.token});

  final String? email;
  final String? token;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => Di.sl<AuthCubit>(),
      child: _ResetPasswordPageView(email: email, token: token),
    );
  }
}

class _ResetPasswordPageView extends StatefulWidget {
  const _ResetPasswordPageView({required this.email, required this.token});

  final String? email;
  final String? token;

  @override
  State<_ResetPasswordPageView> createState() => _ResetPasswordPageViewState();
}

class _ResetPasswordPageViewState extends State<_ResetPasswordPageView> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onConfirmPressed(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final email = widget.email;
    final token = widget.token;
    if (email == null || email.isEmpty || token == null || token.isEmpty) {
      _showMessage(
        context: context,
        message:
            'Invalid reset link. Please use the reset link from your email.',
        backgroundColor: Colors.red.shade600,
      );
      return;
    }

    context.read<AuthCubit>().resetPassword(
      token: token,
      email: email,
      password: _passwordController.text.trim(),
      passwordConfirmation: _confirmPasswordController.text.trim(),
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
          message: state.message.isEmpty
              ? 'Password reset successfully.'
              : state.message,
          backgroundColor: AppColors.primaryColor,
        );
        context.read<AuthCubit>().clearState();
        context.go(AppRoutes.login);
      },
      builder: (context, state) {
        return AuthFormLayout(
          title: AppTexts.resetPassword,
          actionText: AppTexts.confirm,
          formKey: _formKey,
          isLoading: state.status == AuthRequestStatus.loading,
          onActionPressed: () => _onConfirmPressed(context),
          fields: [
            LabeledAuthTextField(
              label: AppTexts.newPassword,
              hintText: AppTexts.password,
              isPassword: true,
              validator: Validators.password,
              controller: _passwordController,
            ),
            LabeledAuthTextField(
              label: AppTexts.confirmPassword,
              hintText: AppTexts.confirmPassword,
              isPassword: true,
              validator: (value) => Validators.confirmPassword(
                value,
                _passwordController.text.trim(),
              ),
              controller: _confirmPasswordController,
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
