import 'package:flutter/material.dart';

import 'package:seekho_khelo_jeeto/app/theme/app_radius.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_spacing.dart';
import 'package:seekho_khelo_jeeto/app/theme/app_text_styles.dart';

enum AppButtonVariant { filled, outlined, text }

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.filled,
    this.isLoading = false,
    this.icon,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final bool isLoading;
  final IconData? icon;

  bool get _isInteractive => onPressed != null && !isLoading;

  ButtonStyle get _style => ButtonStyle(
        textStyle: const WidgetStatePropertyAll<TextStyle>(AppTextStyles.title),
        padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
          EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
        ),
        shape: WidgetStatePropertyAll<OutlinedBorder>(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final Widget child = isLoading
        ? const SizedBox(
            width: AppSpacing.md,
            height: AppSpacing.md,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : icon == null
            ? Text(label)
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Icon(icon, size: AppSpacing.md),
                  const SizedBox(width: AppSpacing.sm),
                  Text(label),
                ],
              );

    final VoidCallback? effectiveOnPressed = _isInteractive ? onPressed : null;

    return switch (variant) {
      AppButtonVariant.filled => FilledButton(onPressed: effectiveOnPressed, style: _style, child: child),
      AppButtonVariant.outlined => OutlinedButton(onPressed: effectiveOnPressed, style: _style, child: child),
      AppButtonVariant.text => TextButton(onPressed: effectiveOnPressed, style: _style, child: child),
    };
  }
}
