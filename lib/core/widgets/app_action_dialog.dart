import 'package:erade_academy_app/core/Theme/app_colors.dart';
import 'package:erade_academy_app/core/Theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class AppActionDialog extends StatelessWidget {
  const AppActionDialog({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.cancelText,
    required this.confirmText,
    required this.onConfirm,
    this.onCancel,
  });

  final IconData icon;
  final String title;
  final String description;
  final String cancelText;
  final String confirmText;
  final VoidCallback onConfirm;
  final VoidCallback? onCancel;

  static Future<void> show({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String description,
    required String cancelText,
    required String confirmText,
    required VoidCallback onConfirm,
    VoidCallback? onCancel,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => AppActionDialog(
        icon: icon,
        title: title,
        description: description,
        cancelText: cancelText,
        confirmText: confirmText,
        onConfirm: onConfirm,
        onCancel: onCancel,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 32),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: AppColors.primaryColor, width: 1),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 22),
            Container(
              width: 88,
              height: 88,
              decoration: const BoxDecoration(
                color: AppColors.primaryColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.background, size: 52),
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: AppTextStyles.regular20,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                description,
                style: AppTextStyles.regular15,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 26),
            const Divider(height: 1),
            SizedBox(
              height: 56,
              child: Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed:
                          onCancel ??
                          () =>
                              Navigator.of(context, rootNavigator: true).pop(),
                      style: TextButton.styleFrom(
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(20),
                          ),
                        ),
                      ),
                      child: Text(
                        cancelText,
                        style: AppTextStyles.regular15.copyWith(
                          color: AppColors.cancelDialogButtonColor,
                        ),
                      ),
                    ),
                  ),
                  Container(width: 1, color: const Color(0xFFE5E5EA)),
                  Expanded(
                    child: TextButton(
                      onPressed: onConfirm,
                      style: TextButton.styleFrom(
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.only(
                            bottomRight: Radius.circular(20),
                          ),
                        ),
                      ),
                      child: Text(
                        confirmText,
                        style: AppTextStyles.regular15.copyWith(
                          color: AppColors.doneButtonColor,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
