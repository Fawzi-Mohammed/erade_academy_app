import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:erade_academy_app/core/widgets/app_text_form_field.dart';
import 'package:flutter/material.dart';

class LabeledAuthTextField extends StatelessWidget {
  const LabeledAuthTextField({
    super.key,
    required this.label,
    required this.hintText,
    this.validator,
    this.isPassword = false,
    this.keyboardType,
    this.controller,
    this.onChanged,
    this.bottomSpacing = 24,
  });

  final String label;
  final String hintText;
  final String? Function(String?)? validator;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final double bottomSpacing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomSpacing),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTextStyles.medium16),
          const SizedBox(height: 8),
          AppTextFormField(
            validator: validator,
            isPassword: isPassword,
            hintText: hintText,
            keyboardType: keyboardType,
            controller: controller,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
