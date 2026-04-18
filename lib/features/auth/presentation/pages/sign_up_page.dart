import 'package:erade_academy_app/app/di.dart';
import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:erade_academy_app/core/constants/app_routes.dart';
import 'package:erade_academy_app/core/constants/app_texts.dart';
import 'package:erade_academy_app/core/utils/validators.dart';
import 'package:erade_academy_app/core/widgets/app_action_dialog.dart';
import 'package:erade_academy_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:erade_academy_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:erade_academy_app/features/auth/presentation/widgets/auth_form_layout.dart';
import 'package:erade_academy_app/features/auth/presentation/widgets/labeled_auth_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

enum AcademicStatus { student, teacher }

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => Di.sl<AuthCubit>(),
      child: const _SignUpPageView(),
    );
  }
}

class _SignUpPageView extends StatefulWidget {
  const _SignUpPageView();

  @override
  State<_SignUpPageView> createState() => _SignUpPageViewState();
}

class _SignUpPageViewState extends State<_SignUpPageView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  AcademicStatus _selectedStatus = AcademicStatus.student;

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed(BuildContext context) {
    final authCubit = context.read<AuthCubit>();
    if (authCubit.state.status == AuthRequestStatus.loading) {
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    authCubit.register(
      name: username,
      username: username,
      email: _emailController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      academicStatus: _selectedStatus.name,
      password: password,
      passwordConfirmation: password,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == AuthRequestStatus.initial) {
          return;
        }

        if (state.status == AuthRequestStatus.failure) {
          _showMessage(
            context: context,
            message: state.message,
            backgroundColor: Colors.red.shade600,
          );
          context.read<AuthCubit>().clearState();
          return;
        }

        if (state.status != AuthRequestStatus.success || state.token.isEmpty) {
          return;
        }

        context.read<AuthCubit>().clearState();
        _showSignUpSuccessDialog(context);
      },
      builder: (context, state) {
        return AuthFormLayout(
          title: AppTexts.signUp,
          actionText: AppTexts.signUp,
          formKey: _formKey,
          isLoading: state.status == AuthRequestStatus.loading,
          onActionPressed: () => _onSignUpPressed(context),
          fields: [
            LabeledAuthTextField(
              label: AppTexts.email,
              hintText: AppTexts.email,
              validator: Validators.email,
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
            ),
            LabeledAuthTextField(
              label: AppTexts.phoneNumber,
              hintText: AppTexts.phoneNumber,
              keyboardType: TextInputType.phone,
              validator: Validators.phoneNumber,
              controller: _phoneController,
            ),
            LabeledAuthTextField(
              label: AppTexts.username,
              hintText: AppTexts.username,
              validator: Validators.username,
              controller: _usernameController,
            ),
            LabeledAuthTextField(
              label: AppTexts.password,
              hintText: AppTexts.password,
              isPassword: true,
              validator: Validators.password,
              controller: _passwordController,
            ),
            Text(AppTexts.academicStatus, style: AppTextStyles.medium16),
            const SizedBox(height: 8),
            AcademicStatusSelector(
              selectedStatus: _selectedStatus,
              onStatusChanged: (status) {
                setState(() {
                  _selectedStatus = status;
                });
              },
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

  void _showSignUpSuccessDialog(BuildContext context) {
    AppActionDialog.show(
      context: context,
      icon: Icons.check,
      title: AppTexts.signUpSuccessful,
      description: AppTexts.signUpSuccessDescription,
      cancelText: AppTexts.cancel,
      confirmText: AppTexts.done,
      onCancel: () => Navigator.of(context, rootNavigator: true).pop(),
      onConfirm: () {
        Navigator.of(context, rootNavigator: true).pop();
        context.go(AppRoutes.login);
      },
    );
  }
}

class AcademicStatusSelector extends StatelessWidget {
  const AcademicStatusSelector({
    super.key,
    required this.selectedStatus,
    required this.onStatusChanged,
  });

  final AcademicStatus selectedStatus;
  final ValueChanged<AcademicStatus> onStatusChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.primaryColor),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          _StatusOption(
            label: AppTexts.student,
            isSelected: selectedStatus == AcademicStatus.student,
            onTap: () => onStatusChanged(AcademicStatus.student),
          ),
          Container(width: 1, height: 46, color: AppColors.primaryColor),
          _StatusOption(
            label: AppTexts.teacher,
            isSelected: selectedStatus == AcademicStatus.teacher,
            onTap: () => onStatusChanged(AcademicStatus.teacher),
          ),
        ],
      ),
    );
  }
}

class _StatusOption extends StatelessWidget {
  const _StatusOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: isSelected ? AppColors.primaryColor : AppColors.hederColor,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 46,
            child: Center(
              child: Text(
                label,
                style: AppTextStyles.extraBold16.copyWith(
                  color: isSelected
                      ? AppColors.background
                      : AppColors.primaryColor,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
