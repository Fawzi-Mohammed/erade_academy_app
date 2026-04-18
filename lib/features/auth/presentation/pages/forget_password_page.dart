import 'package:erade_academy_app/app/di.dart';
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

class ForgetPasswordPage extends StatelessWidget {
  const ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => Di.sl<AuthCubit>(),
      child: const _ForgetPasswordPageView(),
    );
  }
}

class _ForgetPasswordPageView extends StatefulWidget {
  const _ForgetPasswordPageView();

  @override
  State<_ForgetPasswordPageView> createState() =>
      _ForgetPasswordPageViewState();
}

class _ForgetPasswordPageViewState extends State<_ForgetPasswordPageView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSendPressed(BuildContext context) {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    context.read<AuthCubit>().forgotPassword(
      email: _emailController.text.trim(),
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
          final message = state.message.trim().isEmpty
              ? 'Unable to send the reset link right now. Please try again.'
              : state.message;
          _showMessage(
            context: context,
            message: message,
            backgroundColor: Colors.red.shade600,
          );
          context.read<AuthCubit>().clearState();
          return;
        }

        if (state.status != AuthRequestStatus.success) {
          return;
        }

        final location = Uri(
          path: AppRoutes.resetPassword,
          queryParameters: {'email': _emailController.text.trim()},
        ).toString();
        context.read<AuthCubit>().clearState();
        context.push(location);
      },
      builder: (context, state) {
        return AuthFormLayout(
          title: AppTexts.forgetPassword,
          actionText: AppTexts.send,
          formKey: _formKey,
          isLoading: state.status == AuthRequestStatus.loading,
          onActionPressed: () => _onSendPressed(context),
          fields: [
            LabeledAuthTextField(
              label: AppTexts.emailAddress,
              hintText: AppTexts.emailAddress,
              validator: Validators.email,
              keyboardType: TextInputType.emailAddress,
              controller: _emailController,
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
